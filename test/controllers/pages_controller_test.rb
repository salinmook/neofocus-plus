require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
    include Devise::Test::IntegrationHelpers

    test "guests are sent to the login page" do
        [menu_url, levels_url, profile_url].each do |url|
            get url
            assert_redirected_to new_user_session_path
        end
    end

    test "guests can open the home page" do
        get root_url
        assert_response :success 
    end

    test "signed in users are sent from home to the menu" do
        sign_in users(:player)
        get root_url
        assert_redirected_to menu_path
    end
end

