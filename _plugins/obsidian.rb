# Obsidian 문법을 웹용으로 바꿔 주는 작은 플러그인
# - _posts 글: 본문 맨 앞 H1(# 제목)은 항상 지움 (제목은 YAML title로 화면 위에 이미 나옴)
# - [[PD 노트]] (예: [[TLP-44_제목]]) -> 퓨어담마 원문으로 가는 링크 (_data/pd_links.json에 번호가 있을 때)
# - 그 밖의 [[노트]] / [[노트|별칭]] -> 글자만 남김 (앞의 'R_' 같은 식별자는 뗌)
# - ![[임베드]] -> 지움
# - > [!type] 제목 (callout) -> 굵은 제목이 있는 인용 상자
module ObsidianWeb
  def self.label_for(name)
    name.sub(/\A[A-Za-z]{1,5}(?:-\d+(?:\.\d+)?)?_/, "")
  end

  def self.link(target, alias_text, links)
    path, anchor = target.split("#", 2)
    name = path.to_s.split("/").last.to_s.strip
    if name.empty?
      return alias_text || anchor.to_s
    end
    code = name[/\A([A-Z]{2,5}-\d+(?:\.\d+)?)_/, 1]
    label = alias_text || label_for(name)
    label = "#{label} › #{anchor}" if anchor && !alias_text
    url = code && links[code]
    url ? "[#{label}](#{url})" : label
  end
end

Jekyll::Hooks.register [:posts, :pages], :pre_render do |doc|
  next unless doc.extname == ".md"
  links = doc.site.data["pd_links"] || {}
  c = doc.content
  if doc.is_a?(Jekyll::Document) && doc.collection.label == "posts"
    c = c.sub(/\A\s*#[ \t]+[^\n]*\n/, "")
  elsif doc.data["title"]
    c = c.sub(/\A\s*#[ \t]+#{Regexp.escape(doc.data["title"].to_s)}[ \t]*\n/, "")
  end
  c = c.gsub(/!\[\[[^\]]*\]\]/, "")
  c = c.gsub(/\[\[([^\]|\\]*)\\?\|([^\]]+)\]\]/) { ObsidianWeb.link($1, $2, links) }
  c = c.gsub(/\[\[([^\]]+)\]\]/) { ObsidianWeb.link($1, nil, links) }
  c = c.gsub(/^([ \t]*>[ \t]*)\[!(\w+)\][-+]?[ \t]*(.*)$/) do
    pre, type, title = $1, $2, $3.strip
    title = type.capitalize if title.empty?
    "#{pre}**#{title}**\n#{pre.rstrip}"
  end
  doc.content = c
end
