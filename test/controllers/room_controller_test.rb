require "test_helper"

class RoomControllerTest < ActionDispatch::IntegrationTest
  test "should get export_csv" do
    get room_export_csv_url
    assert_response :success
  end
end
