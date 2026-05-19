class CreateFeedbacks < ActiveRecord::Migration[7.1]
    def change
      # Postgre SQL'in uuid üretme özelliğini açıyoruz
      enable_extension 'pgcrypto' unless extension_enabled?('pgcrypto')

      create_table :feedbacks, id: :uuid do |t|
        t.string :customer_name, null: false
        t.string :email
        t.string :channel, null: false
        t.integer :rating, null: false
        t.text :comment, null: false
        t.string :status, default: "new"

        t.timestamps # bu satır ile birlikte created_at, updated_at otomatik oluşturulur.
      end
    end
end
