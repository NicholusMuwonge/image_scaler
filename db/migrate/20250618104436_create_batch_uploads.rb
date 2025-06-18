class CreateBatchUploads < ActiveRecord::Migration[8.0]
  def change
    create_table :batch_uploads do |t|
      t.string :name, null: false, index: true
      t.text :description, default: ''
      t.integer :status, default: 0

      t.timestamps
    end
  end
end
