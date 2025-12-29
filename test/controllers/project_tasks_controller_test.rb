require "test_helper"

class ProjectTasksControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get project_tasks_show_url
    assert_response :success
  end

  test "should get new" do
    get project_tasks_new_url
    assert_response :success
  end

  test "should get create" do
    get project_tasks_create_url
    assert_response :success
  end
end
