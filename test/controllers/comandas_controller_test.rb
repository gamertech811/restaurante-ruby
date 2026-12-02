require "test_helper"

class ComandasControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get comandas_index_url
    assert_response :success
  end

  test "should get show" do
    get comandas_show_url
    assert_response :success
  end
end
