class DashboardController < ApplicationController
  def show
    movements = current_user.movements.in_month(Date.current)
    @income = movements.income.sum(:amount)
    @expenses = movements.expense.sum(:amount)
    @balance = @income - @expenses
    @budgets = current_user.budgets.for_month(Date.current).includes(:category).order(:category_id)
  end
end