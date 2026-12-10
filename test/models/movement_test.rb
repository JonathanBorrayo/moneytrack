require "test_helper"

class MovementTest < ActiveSupport::TestCase
  test "toma el tipo de su categoría" do
    movement = users(:ana).movements.create!(category: categories(:ana_salary), amount: 10, occurred_on: Date.current)
    assert movement.income?
  end

  test "no acepta la categoría de otro usuario" do
    movement = users(:ana).movements.new(category: categories(:beto_food), amount: 10, occurred_on: Date.current)
    assert_not movement.valid?
  end

  test "el monto debe ser mayor a cero" do
    assert_not users(:ana).movements.new(category: categories(:ana_food), amount: 0, occurred_on: Date.current).valid?
  end
end
