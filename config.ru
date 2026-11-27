# Serve the static site generated in _site/
require "rack"

# Gzip responses when the client supports it
use Rack::Deflater

use Rack::Static,
  urls: [""],
  root: "_site",
  index: "index.html",
  header_rules: [
    # HTML and everything else: short cache, content changes on each deploy
    [:all, { "cache-control" => "public, max-age=300" }],
    # Static assets: longer cache
    [%w[css js png jpg jpeg gif svg webp ico woff woff2],
     { "cache-control" => "public, max-age=86400" }]
  ]

run ->(_env) { [404, { "content-type" => "text/plain" }, ["Not Found"]] }
