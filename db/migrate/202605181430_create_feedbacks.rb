class CreateFeedbacks < ActiveRecord::Migration[7.1]
    def change
      create_table :feedbacks do |t|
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
