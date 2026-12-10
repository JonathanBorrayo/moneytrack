class MovementsController < ApplicationController
  before_action :set_movement, only: [:edit, :update, :destroy]
  
  def index
    @month = selected_month
    @movements = current_user.movements.includes(:category).in_month(@month).recent
    @movements = @movements.where(category_id: params[:category_id]) if params[:category_id].present?
  end

  def new
    @movement = current_user.movements.new(occurred_on: Date.current)
  end

  def create
    @movement = current_user.movements.new(movement_params)
    if @movement.save
      redirect_to root_path, notice: t(".created")
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @movement.update(movement_params)
      redirect_to movements_path, notice: t(".updated")
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @movement.destroy
    redirect_to movements_path, notice: t(".destroyed"), status: :see_other
  end

  private

    def selected_month
      Date.strptime(params[:month], "%Y-%m")
    rescue TypeError, Date::Error
      Date.current
  end

  def set_movement
    @movement = current_user.movements.find(params[:id])
  end

  def movement_params
    params.require(:movement).permit(:category_id, :amount, :occurred_on, :note)
  end
end