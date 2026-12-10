require "test_helper"

class DashboardChartsTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup { sign_in users(:ana) }

  test "la dona recibe los gastos por categoría" do
    get root_path(locale: "es")
    assert_match '[["Comida","150.5"]]', response.body
  end

  test "la tendencia incluye ingresos y gastos" do
    get root_path(locale: "es")
    assert_match '"name":"Ingresos"', response.body
    assert_match '"name":"Gastos"', response.body
  end

  test "puedo ver otro mes" do
    last_month = Date.current.prev_month
    users(:ana).movements.create!(category: categories(:ana_food), amount: 70, occurred_on: last_month)
    get root_path(locale: "es", month: last_month.strftime("%Y-%m"))
    assert_match "$70.00", response.body
    assert_match "Ir al mes actual", response.body
  end

  test "un mes inválido muestra el mes actual" do
    get root_path(month: "abc")
    assert_response :success
    assert_match "$20,000.00", response.body
  end
end