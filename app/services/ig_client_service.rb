class IGClientService
  @base_url
  @token
  @cst
  @api_key
  @connection

  def initialize(username, password, api_key)
    @base_url = 'https://demo-api.ig.com'
    @api_key = api_key
    @connection = Faraday.new(url: @base_url) do |faraday|
      faraday.request  :url_encoded             # form-encode POST params
      faraday.response :logger                  # log requests to STDOUT
      faraday.adapter  Faraday.default_adapter  # make requests with Net::HTTP
    end
    response = auth(username, password)
    @token = response.headers["x-security-token"]
    @cst = response.headers["CST"]
    self
  end

  def fetch_deal_history(from)
    request = @connection.get do |req|
      from = from.strftime("%FT%R")
      req.url "/gateway/deal/history/transactions?from=#{from}&pageSize=0"
      req.headers['Content-Type'] = 'application/json; charset=UTF-8'
      req.headers['accept'] = 'application/json; charset=UTF-8'
      req.headers['X-IG-API-KEY'] = @api_key
      req.headers['CST'] = @cst
      req.headers['X-SECURITY-TOKEN'] = @token
      req.headers['version'] = '2'
    end

    transactions = JSON.parse(request.body)["transactions"]
    transactions.each do |transaction|
      transaction["profitAndLoss"] = transaction["profitAndLoss"].delete(transaction["currency"]).to_f
      transaction["size"] = transaction["size"].to_i
      transaction['closeLevel'] = transaction['closeLevel'].to_f
      transaction['openLevel'] = transaction['openLevel'].to_f
    end
    transactions
  end

  private
  def auth(username, password)
    @connection.post do |req|
      req.url '/gateway/deal/session'
      req.headers['Content-Type'] = 'application/json; charset=UTF-8'
      req.headers['accept'] = 'application/json; charset=UTF-8'
      req.headers['X-IG-API-KEY'] = @api_key
      req.headers['version'] = '2'
      req.body = { identifier: username, password: password }.to_json
    end
  end
end