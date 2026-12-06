# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = "suada-plugin-progress"
  spec.version = "0.1.0"
  spec.summary = "A progress bar for Suada slide decks"
  spec.authors = ["ydah"]
  spec.homepage = "https://github.com/ydah/suada-plugin-progress"
  spec.license = "MIT"
  spec.files = Dir["lib/*.rb", "LICENSE", "README.md", "example/deck.md"]
  spec.required_ruby_version = ">= 3.4"
  spec.add_dependency "suada", "~> 1.0.0"
end
