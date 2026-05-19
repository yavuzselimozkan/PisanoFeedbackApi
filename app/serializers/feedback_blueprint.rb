class FeedbackBlueprint < Blueprinter::Base
    identifier :id

    # Liste, index ekranına dönecek response
    view :list_view do
      fields :customer_name, :comment, :status, :channel, :rating
    end

    # Detay, show ekranında dönecek response
    view :detail_view do
      include_view :list_view # yukardakileri alır
      fields :email, :created_at, :updated_at
    end
end
