# 본문(_texts) 파일만 올리면 대문·메뉴 목록과 이전/다음 글 순서가 자동으로 채워지게 합니다.
# - 묶음: front matter의 section(waharaka|puredhamma)과 group(CD001, DE …)
# - 순서: file_id의 자연 순서(CD005-2 < CD005-10)
# - 목록 제목: "file_id list_title" (list_title이 없으면 title)
# - 목록에서 빼려면 hub: false
# 또한 summary가 있는 글은 검색엔진 설명(description)으로 summary를 씁니다.
module HubItems
  class Generator < Jekyll::Generator
    priority :high

    SECTIONS = { 'waharaka' => 'waharaka', 'puredhamma' => 'pd_parts' }.freeze

    def natural(id)
      id.to_s.split(/(\d+)/).map { |s| s.match?(/\A\d+\z/) ? s.rjust(8, '0') : s }.join
    end

    def generate(site)
      texts = site.collections['texts']&.docs || []
      docs = texts + site.posts.docs + (site.collections['reflections']&.docs || [])
      docs.each do |doc|
        summary = doc.data['summary'].to_s.strip
        doc.data['description'] = summary if doc.data['description'].to_s.strip.empty? && !summary.empty?
      end

      hub = (site.data['hub'] ||= {})
      SECTIONS.each do |section, key|
        groups = (hub[key] ||= [])
        listed = texts.select { |d| d.data['section'] == section && d.data['hub'] != false && d.data['group'] }
        listed.group_by { |d| d.data['group'].to_s }.each do |code, list|
          items = list.sort_by { |d| natural(d.data['file_id'] || d.basename_without_ext) }.map do |d|
            fid = d.data['file_id'] || d.basename_without_ext
            label = d.data['list_title'] || d.data['title']
            { 'title' => "#{fid} #{label}", 'url' => d.url }
          end
          group = groups.find { |g| g['code'].to_s == code }
          unless group
            group = { 'code' => code }
            groups << group
          end
          group['items'] = items
        end
        groups.sort_by! { |g| natural(g['code']) } if key == 'waharaka'
      end
    end
  end
end
