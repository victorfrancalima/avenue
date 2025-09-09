class ClimatesController < ApplicationController
  before_action :set_climate, only: %i[ show edit update destroy ]

  # GET /climates or /climates.json
  def index
    @climates = Climate.all
  end

  # GET /climates/1 or /climates/1.json
  def show
  end

  # GET /climates/new
  def new
    @climate = Climate.new
  end

  # GET /climates/1/edit
  def edit
  end

  # POST /climates or /climates.json
  def create
    @climate = Climate.new(climate_params)

    begin
      client = ::WeatherImporter::Client.new
      data = client.get_weather(@climate.zip_code)
      set_data(data)
    rescue => exception
      Rails.logger.error("Unexpected error to create climate: #{exception.message}")
    end

    respond_to do |format|
      if @climate.save
        Rails.cache.fetch("climate/#{@climate.id}", expires_in: 30.minutes) do
          @climate
        end
        format.html { redirect_to @climate, notice: "Climate was successfully created." }
        format.json { render :show, status: :created, location: @climate }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @climate.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /climates/1 or /climates/1.json
  def update
    respond_to do |format|
      if @climate.update(climate_params)
        format.html { redirect_to @climate, notice: "Climate was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @climate }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @climate.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /climates/1 or /climates/1.json
  def destroy
    @climate.destroy

    respond_to do |format|
      format.html { redirect_to climates_path, notice: "Climate was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_climate
      @climate = Climate.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def climate_params
      params.require(:climate).permit(:zip_code, :city, :country, :temp, :temp_min, :temp_max, :humidity, :pressure, :timezone)
    end

    def set_data(data)
      @climate.city = data.name
      @climate.country = "US"
      @climate.temp = data.main.temp
      @climate.temp_min = data.main.temp_min
      @climate.temp_max = data.main.temp_max
      @climate.humidity = data.main.humidity
      @climate.pressure = data.main.pressure
      @climate.timezone = data.timezone
    end
end
