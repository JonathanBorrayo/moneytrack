class DashboardController < ApplicationController
  def show
    movements = current_user.movements.in_month(Date.current)
    @income = movements.income.sum(:amount)
    @expenses = movements.expense.sum(:amount)
    @balance = @income - @expenses
    @expenses_by_category = expenses_by_category(movements)
    @budgets = current_user.budgets.for_month(Date.current).includes(:category).order(:category_id)
  end

  private

  def expenses_by_category(movements)
    totals = movements.expense.group(:category_id).sum(:amount)
    categories = current_user.categories.where(id: totals.keys).index_by(&:id)
    totals.map { |id, total| [categories[id].display_name, total] }.sort_by { |_, total| -total }
  end
end