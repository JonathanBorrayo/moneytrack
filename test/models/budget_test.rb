require "test_helper"

class BudgetTest < ActiveSupport::TestCase
  setup { @ana = users(:ana) }

  test "el total suma todos los gastos del mes" do
    budget = @ana.budgets.create!(month: Date.current, amount: 1000)
    assert_equal 150.50, budget.spent
    assert_equal 849.50, budget.remaining
    assert_equal 15, budget.percent
  end

  test "el de categoría solo suma esa categoría" do
    other = @ana.categories.create!(name: "Cine", kind: :expense)
    @ana.movements.create!(category: other, amount: 99, occurred_on: Date.current)
    budget = @ana.budgets.create!(month: Date.current, amount: 100, category: categories(:ana_food))
    assert_equal 150.50, budget.spent
    assert budget.remaining.negative?
  end

  test "no permite dos presupuestos totales en el mismo mes" do
    @ana.budgets.create!(month: Date.current, amount: 1000)
    assert_not @ana.budgets.new(month: Date.current, amount: 500).valid?
  end

  test "solo acepta categorías de gasto propias" do
    assert_not @ana.budgets.new(month: Date.current, amount: 100, category: categories(:ana_salary)).valid?
    assert_not @ana.budgets.new(month: Date.current, amount: 100, category: categories(:beto_food)).valid?
  end
end
