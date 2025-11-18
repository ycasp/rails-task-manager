class TasksController < ApplicationController
  before_action :set_task, only: [:show, :edit, :update, :destroy]

  def index
    @tasks = Task.all
  end

  def show
  end

  def new
    @task = Task.new
  end

  def create
    task = Task.create(permitted_task_params)
    redirect_to task_path(task.id)
  end

  def edit
  end

  def update
    @task.update(permitted_task_params)
    redirect_to task_path(@task.id)
  end

  def destroy
    @task.destroy
    redirect_to tasks_path
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def permitted_task_params
    params.require("task").permit(:title, :details, :completed)
  end
end
