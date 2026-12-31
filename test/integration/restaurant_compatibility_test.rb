require 'test_helper'

class RestaurantCompatibilityTest < ActionDispatch::IntegrationTest
  setup do
    @restaurant = Restaurant.create!(name: 'Corner Kitchen', address: '12 Main Street', category: 'french')
  end

  test 'the restaurant list and detail pages render persisted records' do
    assert_no_difference('Restaurant.count') do
      get '/restaurants'
      assert_response :success
      assert_includes response.body, @restaurant.name
      get restaurant_path(@restaurant)
      assert_response :success
      assert_includes response.body, @restaurant.name
    end
  end

  test 'ratings stay in range and reviews belong to their restaurant' do
    review = @restaurant.reviews.create!(content: 'Great meal', rating: 5)
    assert_equal @restaurant, review.reload.restaurant
    assert_not @restaurant.reviews.build(content: 'Out of range', rating: 6).valid?
    assert_difference('Review.count', -1) { @restaurant.destroy! }
  end

  test 'Sprockets serves the stylesheet and JavaScript used by the layout' do
    get ActionController::Base.helpers.asset_path('application.css')
    assert_response :success
    assert_includes response.body, '.btn-primary'
    assert_includes response.body, '.navbar-lewagon'

    get ActionController::Base.helpers.asset_path('application.js')
    assert_response :success
    assert_includes response.body, 'Turbolinks'
  end
end
