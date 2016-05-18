class HistoriesController < ApplicationController

  def index

  end

  def refresh
    username = params[:username]
    password = params[:password]
    if params[:production]
      api_key = 'c1abed0832822d4967ba576a6bca4019798b7844'
      api_url = 'https://api.ig.com'
    else
      api_key = 'd5c97c35af163e0dcdfb1d1ea546e6c4d1050d85'
      api_url = 'https://demo-api.ig.com'

      if params[:username].empty? && params[:password].empty?
        username = 'spreadj'
        password = 'Love2trade!'
      end
    end
    if username.empty? || password.empty?
      redirect_to root_url, alert: 'Please, enter username and password'
    else
      authorize(username, password, api_key, api_url)
      fetch_deal_history(2.years.ago.at_beginning_of_year)
      render :index
    end
  end

  def histories_params
    params.permit(:username, :password, :production)
  end

  private
  def authorize(username, password, api_key, api_url)
    @service = IGClientService.new(username, password, api_key, api_url)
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
