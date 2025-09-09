require "application_system_test_case"

class ClimatesTest < ApplicationSystemTestCase
  setup do
    @climate = climates(:one)
  end

  test "visiting the index" do
    visit climates_url
    assert_selector "h1", text: "Climates"
  end

  test "should create climate" do
    visit climates_url
    click_on "New climate"

    fill_in "City", with: @climate.city
    fill_in "Country", with: @climate.country
    fill_in "Float", with: @climate.float
    fill_in "Humidity", with: @climate.humidity
    fill_in "Pressure", with: @climate.pressure
    fill_in "Temp", with: @climate.temp
    fill_in "Temp max", with: @climate.temp_max
    fill_in "Temp min", with: @climate.temp_min
    fill_in "Timezone", with: @climate.timezone
    fill_in "Zip code", with: @climate.zip_code
    click_on "Create Climate"

    assert_text "Climate was successfully created"
    click_on "Back"
  end

  test "should update Climate" do
    visit climate_url(@climate)
    click_on "Edit this climate", match: :first

    fill_in "City", with: @climate.city
    fill_in "Country", with: @climate.country
    fill_in "Float", with: @climate.float
    fill_in "Humidity", with: @climate.humidity
    fill_in "Pressure", with: @climate.pressure
    fill_in "Temp", with: @climate.temp
    fill_in "Temp max", with: @climate.temp_max
    fill_in "Temp min", with: @climate.temp_min
    fill_in "Timezone", with: @climate.timezone
    fill_in "Zip code", with: @climate.zip_code
    click_on "Update Climate"

    assert_text "Climate was successfully updated"
    click_on "Back"
  end

  test "should destroy Climate" do
    visit climate_url(@climate)
    click_on "Destroy this climate", match: :first

    assert_text "Climate was successfully destroyed"
  end
end
