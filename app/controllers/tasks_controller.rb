class TasksController < ApplicationController
  before_action :set_task, only: [ :show, :edit, :destroy, :update ]
  def index
    @tasks = Task.all
  end

  def show
    # factorized with before action
  end

  def new
    # to give the model as parameter to the form
    @task = Task.new()
  end

  def create
    # 2. use the permit-locked params
    @task = Task.new(task_param)
    @task.save

    # redirect to the new task
    redirect_to task_path(@task.id)
  end

  def edit
    # factorized with before action
  end

  def update
    # factorized with before action
    @task.update(task_param)
    redirect_to task_path(@task.id)
  end

  def destroy
    # factorized with before action
    @task.destroy

    # retourne à la list des tâches générales
    redirect_to tasks_path
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def task_param
    # 1. add permissions to which params can be set
    params.require(:task).permit(:title, :details, :completed)
  end
end
