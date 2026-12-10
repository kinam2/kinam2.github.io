# 본문(_texts) 파일만 올리면 대문·메뉴 목록과 이전/다음 글 순서가 자동으로 채워지게 합니다.
# - 묶음: front matter의 section(waharaka|puredhamma)과 group(CD001, DE …)
# - 경전해설(section: sutta): nikaya › sutta_collection › file_id 순. 독립 HTML은 _data/hub.yml의 sutta_html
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
      build_sutta(texts, hub)
    end

    def anchor_id(code, name)
      "#{code}-#{name.to_s.unicode_normalize(:nfd).gsub(/\p{Mn}/, '').gsub(/[^A-Za-z0-9]+/, '-').gsub(/\A-|-\z/, '')}"
    end

    def build_sutta(texts, hub)
      nikayas = (hub['sutta_nikayas'] ||= [])
      entries = texts.select { |d| d.data['section'] == 'sutta' && d.data['hub'] != false && d.data['nikaya'] }.map do |d|
        { 'nikaya' => d.data['nikaya'], 'collection' => d.data['sutta_collection'],
          'sort' => (d.data['file_id'] || d.basename_without_ext).to_s,
          'title' => d.data['list_title'] || d.data['title'], 'url' => d.url, 'doc' => d }
      end
      (hub['sutta_html'] || []).each do |h|
        entries << { 'nikaya' => h['nikaya'], 'collection' => h['collection'], 'sort' => (h['sort'] || h['title']).to_s,
                     'title' => h['title'], 'url' => h['url'] }
      end
      nikayas.each { |n| %w[items collections count].each { |k| n.delete(k) } }
      entries.group_by { |e| e['nikaya'] }.each do |name, list|
        nk = nikayas.find { |n| n['name'] == name }
        unless nk
          nk = { 'name' => name }
          nikayas << nk
        end
        nk['code'] ||= name.to_s[/\A\S+/]
        nk['count'] = list.size
        nk['items'] = list.reject { |e| e['collection'] }.sort_by { |e| natural(e['sort']) }
        nk['collections'] = list.select { |e| e['collection'] }.group_by { |e| e['collection'] }.map do |cname, items|
          { 'name' => cname, 'id' => anchor_id(nk['code'], cname), 'items' => items.sort_by { |e| natural(e['sort']) } }
        end.sort_by { |c| c['name'] }
        ([nil] + nk['collections']).each do |col|
          items = col ? col['items'] : nk['items']
          nav = items.map { |e| { 'title' => e['title'], 'url' => e['url'] } }
          items.each do |e|
            doc = e.delete('doc')
            next unless doc
            doc.data['sutta_nav'] = nav
            doc.data['sutta_nikaya_id'] = nk['code']
            doc.data['sutta_collection_id'] = col && col['id']
          end
        end
      end
    end
  end
end
