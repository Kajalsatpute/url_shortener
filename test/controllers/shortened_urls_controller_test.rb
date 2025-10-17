require "test_helper"

class ShortenedUrlsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get shortened_urls_index_url
    assert_response :success
  end
end
