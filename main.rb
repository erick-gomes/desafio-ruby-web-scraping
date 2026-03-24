require "net/http"
require "nokogiri"
require "openssl"
require "certifi"

uri = URI('https://example.com')

response = Net::HTTP.start(uri.host, uri.port,
  use_ssl: true,
  ca_file: Certifi.where
) do |http|
  http.get(uri.path.empty? ? '/' : uri.path)
end

unless response.is_a?(Net::HTTPSuccess)
  abort("Erro na requisição: HTTP #{response.code}")
end

document = Nokogiri::HTML(response.body)
puts "O elemento 'p' é: #{document.at("p")}"