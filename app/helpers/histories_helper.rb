module HistoriesHelper
  def profitable_percentage(transactions)
    if transactions
      profitable_transactions = transactions.select { |transaction| transaction["profitAndLoss"] > 0 }
      profitable_transactions.count.to_f / transactions.count.to_f * 100
    else
      0
    end
  end

  def short_positions(transactions)
    transactions.select { |transaction| transaction["size"] < 0 }
  end

  def long_positions_count(transactions)
    long_positions(transactions).count
  end

  def short_positions_count(transactions)
    short_positions(transactions).count
  end

  def long_positions(transactions)
    transactions.select { |transaction| transaction["size"] > 0 }
  end

  def short_positions_profit_loss(transactions)
    profit_loss = 0
    if transactions
      short_positions = short_positions(transactions)
      short_positions.each do |position|
        profit_loss += position["profitAndLoss"]
      end
    end
    profit_loss
  end

  def long_positions_profit_loss(transactions)
    profit_loss = 0
    if transactions
      long_positions = long_positions(transactions)
      long_positions.each do |position|
        profit_loss += position["profitAndLoss"]
      end
    end
    profit_loss
  end

  def total_positions_profit_loss(transactions)
    profit_loss = long_positions_profit_loss(transactions) + short_positions_profit_loss(transactions)
  end

  def transaction_buy_sell_title(transaction)
    if transaction['size'] > 0
      'BUY | '
    elsif transaction['size'] < 0
      'SELL | '
    end
  end

  def calculate_pips(transaction)
    unless transaction['size'] == 0
      transaction['closeLevel'] - transaction['openLevel']
    else
      0.0
    end
  end

  def calculate_pips_total(transactions)
    total = 0.0
    unless transactions.nil? || transactions.empty?
      transactions.each do |transaction|
        total += calculate_pips(transaction)
      end
    end
    total
  end

  def profit_loss_format(profit_loss)
    profit_loss = ('%.2f' % profit_loss.round(2)).to_f
    if profit_loss > 0
      "<span class='label label-success'>#{profit_loss}</span>"
    elsif profit_loss < 0
      "<span class='label label-danger'>#{profit_loss}</span>"
    end
  end
end
