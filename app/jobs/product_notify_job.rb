class ProductNotifyJob < ApplicationJob
  queue_as :default

  def perform(product_id)
    product = Product.find(product_id)
    Rails.logger.info "🔥 Processing product: #{product.name}"
  end
end