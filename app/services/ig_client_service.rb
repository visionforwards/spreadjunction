class IGClientService
  @base_url
  @token
  @connection

  def initialize(username, password, api_key)
    @base_url = 'https://demo-api.ig.com'
    @connection = Faraday.new(url: @base_url) do |faraday|
      faraday.request  :url_encoded             # form-encode POST params
      faraday.response :logger                  # log requests to STDOUT
      faraday.adapter  Faraday.default_adapter  # make requests with Net::HTTP
    end
    ap auth(username, password, api_key)
  end

  def fetch_deal_history(max_span_seconds)

  end

  private
  def auth(username, password, api_key)
    @connection.post do |req|
      req.url '/gateway/deal/session'
      req.headers['Content-Type'] = 'application/json; charset=UTF-8'
      req.headers['accept'] = 'application/json; charset=UTF-8'
      req.headers['X-IG-API-KEY'] = api_key
      req.headers['version'] = '2'
      req.body = { identifier: username, password: password }.to_json
    end
  end
end