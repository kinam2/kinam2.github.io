require "json"
require "uri"
require "fileutils"
require "nokogiri"

# Build one search index per hub section from the rendered section pages,
# so search covers exactly what each section lists (titles, tags, body text).
module SiteSearch
  SECTIONS = %w[pali waharaka puredhamma sutta inquiry reflections].freeze

  def self.source_for(root, href, baseurl)
    uri = URI.parse(URI::DEFAULT_PARSER.escape(href, /[^\x21-\x7e]/))
    return unless !uri.host && !uri.scheme && uri.path&.start_with?(baseurl + "/")

    relative = URI::DEFAULT_PARSER.unescape(uri.path.delete_prefix(baseurl + "/"))
    return if relative.empty? || relative.include?("\0")

    clean = File.expand_path(relative, root)
    return unless clean.start_with?(root + File::SEPARATOR)

    [clean, File.join(clean, "index.html"), clean + ".html"].find do |file|
      File.extname(file) == ".html" && File.file?(file) &&
        File.realpath(file).start_with?(root + File::SEPARATOR)
    end
  rescue URI::InvalidURIError, ArgumentError
    nil
  end

  def self.passages(file)
    doc = Nokogiri::HTML.parse(File.binread(file), nil, "UTF-8")
    doc.css('script, style, noscript, template, svg, nav, footer, [hidden], [aria-hidden="true"], .metadata-container, .frontmatter, .markdown-embed-link, .edit-block-button').remove
    nodes = doc.css('.canvas-node:not(.canvas-node-group) .canvas-node-content')
    if nodes.empty?
      body = doc.at_css('.post-content') || doc.at_css('main') || doc.at_css('article') || doc.at_css('body')
      nodes = [body].compact
    end
    nodes.flat_map do |node|
      node.css('br').each { |br| br.replace(Nokogiri::XML::Text.new("\n", doc)) }
      node.css('p, h1, h2, h3, h4, h5, h6, li, tr, blockquote, pre, div, section, hr').each do |block|
        block.add_previous_sibling(Nokogiri::XML::Text.new("\n", doc))
        block.add_next_sibling(Nokogiri::XML::Text.new("\n", doc))
      end
      node.text.lines.map { |line| line.gsub(/[[:space:]]+/, ' ').strip }
    end.reject(&:empty?).uniq
  end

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
        source = source_for(root, href, baseurl)
        next unless source
        entry = { 'u' => href, 't' => link.text.gsub(/[[:space:]]+/, ' ').strip, 'p' => passages(source) }
        keys = link.ancestors('li').first&.[]('data-library-entry')
        entry['k'] = keys.gsub(/[[:space:]]+/, ' ').strip if keys
        entry
      end
      File.write(File.join(out, "#{key}.json"), JSON.generate(entries), encoding: 'UTF-8')
      Jekyll.logger.info 'Site search:', "#{key} #{entries.size} documents"
    end
  end
end

Jekyll::Hooks.register :site, :post_write do |site|
  SiteSearch.write(site)
end
