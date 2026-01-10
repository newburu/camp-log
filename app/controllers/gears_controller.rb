class GearsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_gear, only: %i[ show edit update destroy ]

  # GET /gears or /gears.json
  def index
    @gears = current_user.gears
  end

  # GET /gears/1 or /gears/1.json
  def show
  end

  # GET /gears/new
  def new
    @gear = current_user.gears.build
  end

  # GET /gears/1/edit
  def edit
  end

  # POST /gears or /gears.json
  def create
    @gear = current_user.gears.build(gear_params)

    respond_to do |format|
      if @gear.save
        format.html { redirect_to @gear, notice: t("flash.create", model: Gear.model_name.human) }
        format.json { render :show, status: :created, location: @gear }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @gear.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /gears/1 or /gears/1.json
  def update
    respond_to do |format|
      if @gear.update(gear_params)
        format.html { redirect_to @gear, notice: t("flash.update", model: Gear.model_name.human), status: :see_other }
        format.json { render :show, status: :ok, location: @gear }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @gear.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /gears/1 or /gears/1.json
  def destroy
    @gear.destroy!

    respond_to do |format|
      format.html { redirect_to gears_path, notice: t("flash.destroy", model: Gear.model_name.human), status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_gear
      @gear = current_user.gears.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def gear_params
      params.expect(gear: [ :name, :brand, :weight, :memo, :image ])
    end
end
