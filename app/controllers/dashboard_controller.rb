class DashboardController < ApplicationController
  def show
    @month = selected_month
    movements = current_user.movements.in_month(@month)
    @income = movements.income.sum(:amount)
    @expenses = movements.expense.sum(:amount)
    @balance = @income - @expenses
    @expenses_by_category = expenses_by_category(movements)
    @monthly = monthly_evolution
    @budgets = current_user.budgets.for_month(@month).includes(:category).order(:category_id)
  end

  private

  def monthly_evolution
    months = (0..5).map { |i| @month.beginning_of_month << (5 - i) }
    totals = current_user.movements
      .where(occurred_on: months.first..@month.end_of_month)
      .group(:kind, Arel.sql("DATE_TRUNC('month', occurred_on)::date"))
      .sum(:amount)

    %w[income expense].map do |kind|
      {
        name: t("kinds.#{kind}"),
        data: months.map { |month| [ l(month, format: "%b %Y"), totals[[ kind, month ]] || 0 ] }
      }
    end
  end

  def expenses_by_category(movements)
    totals = movements.expense.group(:category_id).sum(:amount)
    categories = current_user.categories.where(id: totals.keys).index_by(&:id)
    totals.map { |id, total| [ categories[id].display_name, total ] }.sort_by { |_, total| -total }
  end
end
