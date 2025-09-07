require "test_helper"

class ProductTest < ActiveSupport::TestCase
  include ActionMailer::TestHelper

  # Add this line to load both products and subscribers fixtures
  fixtures :products, :subscribers

  test "sends email notifications when back in stock" do
    product = products(:tshirt)

    # Set product out of stock
    product.update(inventory_count: 0)

    perform_enqueued_jobs do
      assert_emails 2 do
        product.update(inventory_count: 99)
      end
    end
  end
end
