module HistoriesHelper
  def profitable_percentage(transactions)
    profitable_transactions = transactions.select {|transaction| transaction["profitAndLoss"] > 0}
    profitable_transactions.count / transactions.count * 100
  end

  def short_positions(transactions)
    transactions.select {|transaction| transaction["size"] < 0}
  end

  def long_positions_count(transactions)
    long_positions(transactions).count
  end

  def short_positions_count(transactions)
    short_positions(transactions).count
  end

  def long_positions(transactions)
    transactions.select {|transaction| transaction["size"] > 0}
  end

  def short_positions_profit_loss(transactions)
    profit_loss = 0
    short_positions = short_positions(transactions)
    short_positions.each do |position|
      profit_loss += position["profitAndLoss"]
    end
    profit_loss
  end

  def long_positions_profit_loss(transactions)
    profit_loss = 0
    long_positions = long_positions(transactions)
    long_positions.each do |position|
      profit_loss += position["profitAndLoss"]
    end
    profit_loss
  end

  def total_positions_profit_loss(transactions)
    profit_loss = long_positions_profit_loss(transactions) + short_positions_profit_loss(transactions)
    #currency = transactions.first['currency']
    #profit_loss_format(profit_loss, currency)
  end

  def transaction_buy_sell_title(transaction)
    if transaction['size'] > 0
      'BUY | '
    elsif transaction['size'] < 0
      'SELL | '
    end
  end

  def calculate_pips(transaction)
    if transaction['size'] > 0
      transaction['openLevel'] - transaction['closeLevel']
    elsif transaction['size'] < 0
      transaction['closeLevel'] - transaction['openLevel']
    end
  end

  def profit_loss_format(profit_loss, *currency)
    profit_loss = ('%.2f' % profit_loss.round(2)).to_f
    if profit_loss > 0
      "<span class='label label-success'>#{currency.first unless currency.empty?}#{profit_loss}</span>"
    elsif profit_loss < 0
      "<span class='label label-danger'>(#{currency.first unless currency.empty?}#{profit_loss.abs})</span>"
    end
  end
end
