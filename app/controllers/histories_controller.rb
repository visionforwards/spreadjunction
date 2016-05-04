class HistoriesController < ApplicationController
  def index
    @response = IGClientService.new('spreadj', 'Love2trade!', '4beaaaca3d7b9c94d49dd9ec3a7861e85c04e60b')
  end

  def refresh
    redirect_to histories_index_path
  end
end
