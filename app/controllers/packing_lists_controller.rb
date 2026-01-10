class PackingListsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_packing_list, only: %i[ show edit update destroy ]

  # GET /packing_lists or /packing_lists.json
  def index
    @packing_lists = current_user.packing_lists
  end

  # GET /packing_lists/1 or /packing_lists/1.json
  def show
  end

  # GET /packing_lists/new
  def new
    @packing_list = current_user.packing_lists.build
  end

  # GET /packing_lists/1/edit
  def edit
  end

  # POST /packing_lists or /packing_lists.json
  def create
    @packing_list = current_user.packing_lists.build(packing_list_params)

    respond_to do |format|
      if @packing_list.save
        format.html { redirect_to @packing_list, notice: t("flash.create", model: PackingList.model_name.human) }
        format.json { render :show, status: :created, location: @packing_list }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @packing_list.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /packing_lists/1 or /packing_lists/1.json
  def update
    respond_to do |format|
      if @packing_list.update(packing_list_params)
        format.html { redirect_to @packing_list, notice: t("flash.update", model: PackingList.model_name.human), status: :see_other }
        format.json { render :show, status: :ok, location: @packing_list }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @packing_list.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /packing_lists/1 or /packing_lists/1.json
  def destroy
    @packing_list.destroy!

    respond_to do |format|
      format.html { redirect_to packing_lists_path, notice: t("flash.destroy", model: PackingList.model_name.human), status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_packing_list
      @packing_list = current_user.packing_lists.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def packing_list_params
      params.expect(packing_list: [ :name, :scheduled_at, gear_ids: [] ])
    end
end
