# suada-plugin-progress

This example shows how to package a Suada 1.0 plugin as a standalone Ruby gem. A `progress` code fence turns a completed count and a total into an SVG progress bar. The image's alternative text includes both counts and the percentage.

Add `plugins: progress` to your deck's front matter. In the fence, give the completed count and a positive total. Use `alt` to give the bar a short label.

````markdown
```progress {alt="Rehearsal checks"}
3/5
```
````

## Run the example

Run these commands from the repository root with Ruby 3.4 or later. `SUADA_TRUSTED_PLUGINS=progress` allows Suada to execute the plugin for this command.

```sh
gem install suada --version '~> 1.0.0'
gem build suada-plugin-progress.gemspec
gem install --local ./suada-plugin-progress-0.1.0.gem
SUADA_TRUSTED_PLUGINS=progress suada build example/deck.md --single-file example.html
```

Open `example.html` in a browser and press the right arrow key to advance from 60% to 100%.

## Test

After installing the gem, run `ruby test/smoke.rb` to check the SVG label, image alternative text, and rejection of invalid input.

## License

[MIT](LICENSE)
