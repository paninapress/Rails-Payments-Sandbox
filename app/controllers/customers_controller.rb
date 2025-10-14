class CustomersController < ApplicationController
  before_action :set_merchant

  # GET /merchants/:merchant_id/customers
  def index
    @customers = @merchant.customers.order(created_at: :desc)
  end

  # GET /merchants/:merchant_id/customers/:id
  def show
    @customer = @merchant.customers.find(params[:id])
  end

  # GET /merchants/:merchant_id/customers/new
  def new
    @customer = @merchant.customers.new
  end

  # POST /merchants/:merchant_id/customers
  def create
    @customer = @merchant.customers.new(customer_params)
    if @customer.save
      redirect_to [@merchant, @customer], notice: "Customer created."
    else
      flash.now[:alert] = @customer.errors.full_messages.to_sentence
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_merchant
    # Comes from the nested URL: /merchants/:merchant_id/...
    @merchant = Merchant.find(params[:merchant_id])
  end

  def customer_params
    params.require(:customer).permit(:name, :email)
  end
end
