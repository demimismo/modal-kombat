require "test_helper"

class ModalKombatTest < ActionDispatch::IntegrationTest
  setup do
    load Rails.root.join("db/seeds.rb")
  end

  test "home page renders comparator and rankings" do
    get root_path
    assert_response :success
    assert_includes response.body, "Modal Kombat!"
    assert_includes response.body, "Viena"
    assert_includes response.body, "Berlín"
  end

  test "home form redirects to versus route" do
    get root_path, params: { city1: "vienna", city2: "berlin" }
    assert_redirected_to versus_path(id: "vienna-versus-berlin")
  end

  test "versus page renders both cities and pie charts" do
    get versus_path(id: "vienna-versus-berlin")
    assert_response :success
    assert_includes response.body, "Viena"
    assert_includes response.body, "Berlín"
    assert_includes response.body, "data-controller=\"pie-chart\""
    assert_includes response.body, "30.0%"
    assert_includes response.body, "34.0%"
  end

  test "cities index, show, and about render successfully" do
    get cities_path
    assert_response :success

    get city_path(id: "amsterdam")
    assert_response :success
    assert_includes response.body, "Ámsterdam"

    get about_path
    assert_response :success
  end
end
