class WeatherImporter::Client
  def get_weather(zip_code)
    begin
      data = api.current_weather(zip: zip_code, country: "US")
      return data
    rescue => exception
      Rails.logger.error("Unexpected error for GET OpenWeather data: #{exception.message}")
    end
  end

  def api
    OpenWeather::Client.new(
      api_key: "b7d4821096abfa9d62edb1c19efffdf4"
    )
  end
end
