class HistoriesController < ApplicationController

  def index

  end

  def refresh
    authorize(params[:username], params[:password], params[:api_key])
    fetch_deal_history(2.years.ago.at_beginning_of_year)
    render :index
  end

  def histories_params
    params.permit(:api_key, :username, :password)
  end

  private
  def authorize(username, password, api_key)
    @service = IGClientService.new(username, password, api_key)
  end
  def fetch_deal_history(from)
    transactions_struct = @service.fetch_deal_history(from)
    @transactions = transactions_struct.transactions
    @deals = transactions_struct.deals
    @deals_by_market = transactions_struct.deals_by_market
    @deals_by_span = transactions_struct.deals_by_span
    @deals_by_years_months = transactions_struct.deals_by_years_months
  end
end
