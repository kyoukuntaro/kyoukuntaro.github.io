# Filter after archive generation, before rendering navigation and search.
Jekyll::Hooks.register :site, :pre_render do |site|
  next unless site.active_lang == "en-us"

  site.pages.reject! do |page|
    page.output_ext == ".html" && !%w[/ /publications/ /404.html].include?(page.url)
  end
  site.collections.each_value { |collection| collection.docs.clear }
end
