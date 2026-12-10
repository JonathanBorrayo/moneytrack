class BudgetsController < ApplicationController
  before_action :set_budget, only: [ :edit, :update, :destroy ]

  def index
    @month = selected_month
    @budgets = current_user.budgets.for_month(@month).includes(:category).order(:category_id)
  end

  def new
    @budget = current_user.budgets.new(month: selected_month)
  end

  def create
    @budget = current_user.budgets.new(budget_params)
    if @budget.save
      redirect_to budgets_path(month: @budget.month.strftime("%Y-%m")), notice: t(".created")
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @budget.update(budget_params)
      redirect_to budgets_path(month: @budget.month.strftime("%Y-%m")), notice: t(".updated")
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @budget.destroy
    redirect_to budgets_path(month: @budget.month.strftime("%Y-%m")), notice: t(".destroyed"), status: :see_other
  end

  private

  def set_budget
    @budget = current_user.budgets.find(params[:id])
  end

  def budget_params
    params.require(:budget).permit(:category_id, :amount, :month)
  end
end
