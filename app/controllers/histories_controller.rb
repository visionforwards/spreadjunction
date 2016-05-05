class HistoriesController < ApplicationController

  def index

  end

  def refresh
    authorize(params[:username], params[:password], params[:api_key])
    render :index
  end

  def histories_params
    params.permit(:api_key, :username, :password)
  end

  private
  def authorize(username, password, api_key)
    @service = IGClientService.new(username, password, api_key)
    @transactions = @service.fetch_deal_history(1000000)
    @deals = @transactions.select {|f| f["transactionType"] == "DEAL" }
                 .group_by{ |deal| deal['instrumentName'] }
    ap @deals
  end
end
