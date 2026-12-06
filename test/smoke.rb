# frozen_string_literal: true

require "tmpdir"
require "suada"

ENV["SUADA_TRUSTED_PLUGINS"] = "progress"

Dir.mktmpdir do |directory|
  path = File.join(directory, "deck.md")
  source = <<~MARKDOWN
    ---
    plugins: progress
    ---
    # Example

    ```progress {alt="Review & practice"}
    %s
    ```
  MARKDOWN

  File.write(path, format(source, "3 / 5"))
  begin
    deck = Suada.compile(path)
  rescue Suada::BuildError => error
    abort "Could not render the progress fence: #{error.message}"
  end

  image = Nokogiri::HTML5.fragment(deck.slides.first.html).at_css("img")
  abort "Expected a progress image" unless image
  abort "Expected a label and progress in the alt text" unless image["alt"] == "Review & practice: 3/5 (60%)"

  svg = Nokogiri::XML(File.read(deck.assets.values.fetch(0)))
  text = svg.xpath("//*[local-name()='text']").map(&:content)
  abort "Expected the label and 60% in the progress image" unless text == ["Review & practice", "60%"]

  ["1/0", "6/5", "done"].each do |invalid|
    File.write(path, format(source, invalid))
    abort "Suada should reject #{invalid}" unless Suada.diagnostics(path).any? { |error| error.kind == :plugin }
  end
end

puts "The progress image, alt text, and input checks passed."
