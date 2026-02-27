class BeachesController < ApplicationController
  before_action :set_beach, only: %i[ show edit update destroy ]

  # GET /beaches or /beaches.json
  def index
    @beaches = Beach.all
  end

  # GET /beaches/1 or /beaches/1.json
  def show
  end

  # GET /beaches/new
  def new
    @beach = Beach.new
  end

  # GET /beaches/1/edit
  def edit
  end

  # POST /beaches or /beaches.json
  def create
    @beach = Beach.new(beach_params)

    respond_to do |format|
      if @beach.save
        format.html { redirect_to @beach, notice: "Beach was successfully created." }
        format.json { render :show, status: :created, location: @beach }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @beach.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /beaches/1 or /beaches/1.json
  def update
    respond_to do |format|
      if @beach.update(beach_params)
        format.html { redirect_to @beach, notice: "Beach was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @beach }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @beach.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /beaches/1 or /beaches/1.json
  def destroy
    @beach.destroy!

    respond_to do |format|
      format.html { redirect_to beaches_path, notice: "Beach was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_beach
      @beach = Beach.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def beach_params
      params.expect(beach: [ :name, :lat, :lon, :lieu, :pic ])
    end
end
