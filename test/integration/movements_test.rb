require "test_helper"

class MovementsTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "registrar un gasto te lleva al inicio" do
    sign_in users(:ana)
    assert_difference("Movement.count", 1) do
      post movements_path, params: { movement: { category_id: categories(:ana_food).id, amount: 80, occurred_on: Date.current } }
    end
    assert_redirected_to root_path
  end

  test "no puedes editar movimientos de otra persona" do
    sign_in users(:beto)
    get edit_movement_path(movements(:ana_lunch))
    assert_response :not_found
  end

  test "el inicio muestra el avance del presupuesto" do
    users(:ana).budgets.create!(month: Date.current, amount: 100)
    sign_in users(:ana)
    get root_path(locale: "es")
    assert_match "Te pasaste por $50.50", response.body
  end
end