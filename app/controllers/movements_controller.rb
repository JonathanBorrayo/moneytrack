class MovementsController < ApplicationController
  def index
    @movements = current_user.movements.includes(:category).recent
  end

  def new
    @movement = current_user.movements.new(occurred_on: Date.current)
  end

  def create
    @movement = current_user.movements.new(movement_params)
    if @movement.save
      redirect_to movements_path, notice: t(".created")
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def movement_params
    params.require(:movement).permit(:category_id, :amount, :occurred_on, :note)
  end
end