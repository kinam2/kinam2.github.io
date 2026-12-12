# encoding: utf-8
require "digest"

# Obsidian 문법을 웹용으로 바꿔 주는 작은 플러그인
# - _posts 글: 본문 맨 앞 H1(# 제목)은 항상 지움 (제목은 YAML title로 화면 위에 이미 나옴)
# - [[PD 노트]] (예: [[TLP-44_제목]]) -> 퓨어담마 원문으로 가는 링크 (_data/pd_links.json에 번호가 있을 때)
# - [[사이트 본문]] (예: [[NS-Iti12_제목]]) -> 이 사이트의 그 글 (_texts의 file_id 또는 note 이름이 같을 때)
# - [[#제목]] / [[노트#제목]] -> 그 글의 해당 제목으로 (경전해설 글의 제목에는 고정 id를 붙임)
# - 그 밖의 [[노트]] / [[노트|별칭]] -> 글자만 남김 (앞의 'R_' 같은 식별자는 뗌)
# - ![[임베드]] -> 지움
# - > [!type] 제목 (callout) -> 굵은 제목이 있는 인용 상자
module ObsidianWeb

  HIGHLIGHT_COLORS = {
    "🔴" => "red", "🟠" => "orange", "🟡" => "yellow",
    "🟢" => "green", "🔵" => "blue", "🟣" => "purple"
  }.freeze
  HIGHLIGHT_TOKEN = /(?<!`)(?<ticks>`+)(?!`).*?(?<!`)\k<ticks>(?!`)|<[^<>\n]*>|(?:\G|(?<![=\\]))==(?!=)(?<icon>[🔴🟠🟡🟢🟣🔵])?\uFE0F?(?![ \t=])(?<highlight>.+?)(?<![=\\ \t])==(?:(?![=])|(?===(?:[🔴🟠🟡🟢🟣🔵]\uFE0F?)?(?![ \t=])[^=\r\n]+(?<![ \t])==))/

  # Obsidian ==…== / 색상 지정 강조. 코드 예문은 변환하지 않는다.
  def self.highlights(text)
    fence = nil
    text.each_line.map do |line|
      marker = line[/\A {0,3}(?:> ?)*([~`]{3,})/, 1]
      if fence
        fence = nil if marker && marker.start_with?(fence[0]) && marker.length >= fence.length && line.strip.sub(/\A(?:> ?)+/, "").match?(/\A[~`]+[ \t]*\z/)
        next line
      elsif marker && marker.chars.uniq.length == 1
        fence = marker
        next line
      end
      line.gsub(HIGHLIGHT_TOKEN) do |token|
        match = Regexp.last_match
        next token unless match[:highlight]
        color = HIGHLIGHT_COLORS[match[:icon]]
        classes = color ? "obsidian-highlight hl-#{color}" : "obsidian-highlight"
        %(<mark class="#{classes}" markdown="span">#{match[:highlight]}</mark>)
      end
    end.join
  end

  def self.label_for(name)
    name.sub(/\A[A-Za-z]{1,5}(?:-\d+(?:\.\d+)?)?_/, "")
  end

  # 제목 글자 -> 고정 id. "§2A. …" 꼴은 s2a, 그 밖은 글자에서 만든 짧은 해시.
  def self.heading_id(text)
    t = text.to_s.unicode_normalize(:nfc).gsub(/[[:space:]]+/, " ").strip
    if (m = t.match(/\A§\s*(\d+[A-Za-z]?)\b/))
      "s#{m[1].downcase}"
    else
      "h-#{Digest::SHA1.hexdigest(t)[0, 8]}"
    end
  end

  # 사이트 안 본문: file_id와 note 이름 -> [url, 제목 id를 쓰는 글인지]
  def self.internal(site)
    @internal ||= {}
    @internal[site.object_id] ||= begin
      map = {}
      (site.collections["texts"]&.docs || []).each do |d|
        entry = [d.url, d.data["section"] == "sutta"]
        map[d.data["file_id"].to_s] = entry if d.data["file_id"]
        map[d.data["note"].to_s.unicode_normalize(:nfc)] = entry if d.data["note"]
      end
      map
    end
  end

  def self.link(target, alias_text, links, internal, self_ids)
    path, anchor = target.split("#", 2)
    anchor = anchor&.strip
    name = path.to_s.split("/").last.to_s.strip.unicode_normalize(:nfc)
    if name.empty?
      label = alias_text || anchor.to_s
      return self_ids && anchor ? "[#{label}](##{heading_id(anchor)})" : label
    end
    code = name[/\A([A-Z]{2,5}-\d+(?:\.\d+)?)_/, 1]
    label = alias_text || label_for(name)
    label = "#{label} › #{anchor}" if anchor && !alias_text
    inside = internal[name] || internal[name.split("_", 2).first]
    if inside
      url, ids = inside
      url += "##{heading_id(anchor)}" if anchor && ids
      return "[#{label}](#{url})"
    end
    url = code && links[code]
    url ? "[#{label}](#{url})" : label
  end
end

Jekyll::Hooks.register [:documents, :pages], :pre_render do |doc|
  next unless doc.extname == ".md"
  links = doc.site.data["pd_links"] || {}
  internal = ObsidianWeb.internal(doc.site)
  self_ids = doc.data["section"] == "sutta"
  c = doc.content
  if doc.is_a?(Jekyll::Document) && doc.collection.label == "posts"
    c = c.sub(/\A\s*#[ \t]+[^\n]*\n/, "")
  elsif doc.data["title"]
    c = c.sub(/\A\s*#[ \t]+#{Regexp.escape(doc.data["title"].to_s)}[ \t]*\n/, "")
  end
  if self_ids
    seen = Hash.new(0)
    fence = false
    c = c.each_line.map do |line|
      fence = !fence if line.start_with?("```")
      next line if fence || line !~ /\A(\#{2,6})[ \t]+(.+?)[ \t]*\n?\z/
      hashes, text = $1, $2
      id = ObsidianWeb.heading_id(text)
      seen[id] += 1
      id = "#{id}-#{seen[id]}" if seen[id] > 1
      "#{hashes} #{text} {##{id}}\n"
    end.join
  end
  c = c.gsub(/!\[\[[^\]]*\]\]/, "")
  c = c.gsub(/\[\[([^\]|\\]*)\\?\|([^\]]+)\]\]/) { ObsidianWeb.link($1, $2, links, internal, self_ids) }
  c = c.gsub(/\[\[([^\]]+)\]\]/) { ObsidianWeb.link($1, nil, links, internal, self_ids) }
  c = c.gsub(/^([ \t]*>[ \t]*)\[!(\w+)\][-+]?[ \t]*(.*)$/) do
    pre, type, title = $1, $2, $3.strip
    title = type.capitalize if title.empty?
    "#{pre}**#{title}**\n#{pre.rstrip}"
  end
  doc.content = ObsidianWeb.highlights(c)
end
