# Ouest-France Article API – Ruby example (stdlib only)
# Usage: PILOTERR_API_KEY=your-key ruby article.rb
require "json"
require "net/http"
require "uri"

uri = URI("https://api.piloterr.com/v2/ouestfrance/article")
uri.query = URI.encode_www_form('query' => 'https://www.ouest-france.fr/leditiondusoir/2026-12-04/comment-fabrique-t-on-le-sucre-on-a-visite-l-une-des-19-usines-francaises-voici-les-secrets-d-une-recette-inchangee-depuis-200-ans-2089cbff-84ff-4c2f-b57a-4768c710c90d')

request = Net::HTTP::Get.new(uri)
request["x-api-key"] = ENV.fetch("PILOTERR_API_KEY")

response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) do |http|
  http.request(request)
end

abort "Piloterr error #{response.code}: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

puts JSON.pretty_generate(JSON.parse(response.body))
