require "test_helper"

class SophianesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @sophiane = sophianes(:one)
  end

  test "should get index" do
    get sophianes_url
    assert_response :success
  end

  test "should get new" do
    get new_sophiane_url
    assert_response :success
  end

  test "should create sophiane" do
    assert_difference("Sophiane.count") do
      post sophianes_url, params: { sophiane: { content: @sophiane.content, title: @sophiane.title } }
    end

    assert_redirected_to sophiane_url(Sophiane.last)
  end

  test "should show sophiane" do
    get sophiane_url(@sophiane)
    assert_response :success
  end

  test "should get edit" do
    get edit_sophiane_url(@sophiane)
    assert_response :success
  end

  test "should update sophiane" do
    patch sophiane_url(@sophiane), params: { sophiane: { content: @sophiane.content, title: @sophiane.title } }
    assert_redirected_to sophiane_url(@sophiane)
  end

  test "should destroy sophiane" do
    assert_difference("Sophiane.count", -1) do
      delete sophiane_url(@sophiane)
    end

    assert_redirected_to sophianes_url
  end
end
