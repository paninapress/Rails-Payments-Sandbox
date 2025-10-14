class MerchantsController < ApplicationController
  def index
    @merchants = Merchant.order(created_at: :desc)
  end
end
