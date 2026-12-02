require "test_helper"

class DezporcentoControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get dezporcento_index_url
    assert_response :success
  end
end
