require "minitest/autorun"
require "../lib/tasks"

class TaskManagerTest < Minitest::Test

  def setup
    @task_manager = TaskManagerImpl.new
  end

  def test_queue_size_initially_zero
    assert_equal(0, @task_manager.queueSize())
  end

  def test_add_task_increases_queue_size
    task = Minitest::Mock.new
    @task_manager.queueTask(task)
    assert_equal(1, @task_manager.queueSize())
  end
end