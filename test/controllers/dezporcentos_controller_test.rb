require "test_helper"

class DezporcentosControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get dezporcentos_index_url
    assert_response :success
  end
end
