module HistoriesHelper
  def profitable_percentage(deals)
    ap deals
    profitable_deals = deals.select {|deal| deal["profitAndLoss"] > 0}
    profitable_deals.count / deals.count * 100
  end

  def short_positions(deals)
    deals.select {|deal| deal["size"] < 0}
  end

  def long_positions_count(deals)
    long_positions(deals).count
  end

  def short_positions_count(deals)
    short_positions(deals).count
  end

  def long_positions(deals)
    deals.select {|deal| deal["size"] > 0}
  end

  def short_positions_profit_loss(deals)

  end

  def long_positions_profit_loss(deals)

  end
end
