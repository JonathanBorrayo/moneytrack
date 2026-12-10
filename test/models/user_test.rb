require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "una cuenta nueva recibe 10 categorías" do
    user = User.create!(name: "Carla", email: "carla@example.com", password: "password123")
    assert_equal 10, user.categories.count
  end

  test "el nombre es obligatorio" do
    assert_not User.new(email: "x@example.com", password: "password123").valid?
  end
end
