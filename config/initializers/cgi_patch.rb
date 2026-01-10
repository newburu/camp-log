# Polyfill for CGI.parse which seems to be missing or changed in Ruby 4.0
# The oauth gem relies on CGI.parse.
require 'cgi'
require 'uri'

unless CGI.respond_to?(:parse)
  class CGI
    def self.parse(query)
      params = Hash.new { |h, k| h[k] = [] }
      URI.decode_www_form(query || "").each do |key, value|
        params[key] << value
      end
      params
    end
  end
  Rails.logger.info "Patched CGI.parse for compatibility"
end
