# frozen_string_literal: true

require "cgi"

Suada.plugin "progress" do |plugin|
  plugin.fence "progress" do |input, context|
    counts = /\A([0-9]+)[ \t]*\/[ \t]*([0-9]+)\z/.match(input.source.strip)
    raise ArgumentError, "expected completed / total" unless counts

    completed, total = counts.captures.map(&:to_i)
    raise ArgumentError, "total must be positive and completed must not exceed total" unless total.positive? && completed <= total

    label = input.attrs.fetch(:alt, "Progress")
    percent = 100 * completed / total
    filled_width = 608 * completed / total
    svg = <<~SVG
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 96" width="640" height="96">
        <rect width="640" height="96" rx="16" fill="#ffffff"/>
        <text x="16" y="32" font-family="sans-serif" font-size="22" fill="#1e293b">#{CGI.escapeHTML(label)}</text>
        <text x="624" y="32" text-anchor="end" font-family="sans-serif" font-size="22" font-weight="bold" fill="#1e293b">#{percent}%</text>
        <rect x="16" y="52" width="608" height="24" rx="12" fill="#e2e8f0"/>
        <rect x="16" y="52" width="#{filled_width}" height="24" rx="12" fill="#1d4ed8"/>
      </svg>
    SVG
    context.image(svg, alt: "#{label}: #{completed}/#{total} (#{percent}%)")
  end
end
