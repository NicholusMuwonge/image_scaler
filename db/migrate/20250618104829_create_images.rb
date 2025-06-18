class CreateImages < ActiveRecord::Migration[8.0]
  def change
    create_table :images do |t|
      t.string :title, null: false, index: true
      t.text :description
      t.integer :status, default: 0
      t.references :batch_upload, null: false, foreign_key: true
      t.text :processing_errors

      t.timestamps
    end
  end
end
