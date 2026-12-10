require "test_helper"

class DashboardTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "sin sesión te manda al login" do
    get root_path
    assert_redirected_to new_user_session_path
  end

  test "muestra solo mis totales, en pesos" do
    sign_in users(:ana)
    get root_path
    assert_match "$20,000.00", response.body

    sign_in users(:beto)
    get root_path
    assert_no_match "$20,000.00", response.body
  end
end