require "test_helper"

class PackingListsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @packing_list = packing_lists(:one)
  end

  test "should get index" do
    get packing_lists_url
    assert_response :success
  end

  test "should get new" do
    get new_packing_list_url
    assert_response :success
  end

  test "should create packing_list" do
    assert_difference("PackingList.count") do
      post packing_lists_url, params: { packing_list: { name: @packing_list.name, scheduled_at: @packing_list.scheduled_at } }
    end

    assert_redirected_to packing_list_url(PackingList.last)
  end

  test "should show packing_list" do
    get packing_list_url(@packing_list)
    assert_response :success
  end

  test "should get edit" do
    get edit_packing_list_url(@packing_list)
    assert_response :success
  end

  test "should update packing_list" do
    patch packing_list_url(@packing_list), params: { packing_list: { name: @packing_list.name, scheduled_at: @packing_list.scheduled_at } }
    assert_redirected_to packing_list_url(@packing_list)
  end

  test "should destroy packing_list" do
    assert_difference("PackingList.count", -1) do
      delete packing_list_url(@packing_list)
    end

    assert_redirected_to packing_lists_url
  end
end
