class SophianesController < ApplicationController
  before_action :set_sophiane, only: %i[ show edit update destroy ]

  # GET /sophianes or /sophianes.json
  def index
    @sophianes = Sophiane.all
  end

  # GET /sophianes/1 or /sophianes/1.json
  def show
  end

  # GET /sophianes/new
  def new
    @sophiane = Sophiane.new
  end

  # GET /sophianes/1/edit
  def edit
  end

  # POST /sophianes or /sophianes.json
  def create
    @sophiane = Sophiane.new(sophiane_params)

    respond_to do |format|
      if @sophiane.save
        format.html { redirect_to @sophiane, notice: "Sophiane was successfully created." }
        format.json { render :show, status: :created, location: @sophiane }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @sophiane.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /sophianes/1 or /sophianes/1.json
  def update
    respond_to do |format|
      if @sophiane.update(sophiane_params)
        format.html { redirect_to @sophiane, notice: "Sophiane was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @sophiane }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @sophiane.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /sophianes/1 or /sophianes/1.json
  def destroy
    @sophiane.destroy!

    respond_to do |format|
      format.html { redirect_to sophianes_path, notice: "Sophiane was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_sophiane
      @sophiane = Sophiane.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def sophiane_params
      params.expect(sophiane: [ :title, :content ])
    end
end
