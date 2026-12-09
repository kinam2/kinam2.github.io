require "json"
require "fileutils"
require "nokogiri"

# Build one search index per hub section from the rendered section pages,
# so search covers exactly what each section lists (titles + body text).
module SiteSearch
  SECTIONS = %w[pali waharaka puredhamma inquiry reflections].freeze

  def self.write(site)
    root = File.realpath(site.dest)
    baseurl = site.config['baseurl'].to_s.sub(%r{/$}, '')
    out = File.join(root, 'search')
    FileUtils.mkdir_p(out)
    SECTIONS.each do |key|
      page = File.join(root, key, 'index.html')
      next unless File.file?(page)
      doc = Nokogiri::HTML.parse(File.binread(page), nil, 'UTF-8')
      seen = {}
      entries = doc.css('[data-hub-list] a[href]').filter_map do |link|
        href = link['href']
        next if href.nil? || seen[href]
        seen[href] = true
        source = LibrarySearch.source_for(root, href, baseurl)
        next unless source
        { 'u' => href, 't' => link.text.gsub(/[[:space:]]+/, ' ').strip, 'p' => LibrarySearch.passages(source) }
      end
      File.write(File.join(out, "#{key}.json"), JSON.generate(entries), encoding: 'UTF-8')
      Jekyll.logger.info 'Site search:', "#{key} #{entries.size} documents"
    end
  end
end

Jekyll::Hooks.register :site, :post_write do |site|
  SiteSearch.write(site)
end
