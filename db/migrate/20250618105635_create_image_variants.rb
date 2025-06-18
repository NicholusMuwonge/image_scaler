class CreateImageVariants < ActiveRecord::Migration[8.0]
  def change
    create_table :image_variants do |t|
      t.integer :size, default: 0
      t.integer :status, default: 0
      t.text :processing_error
      t.float :height
      t.float :width
      t.integer :format, default: 0
      t.references :image, null: false, foreign_key: true

      t.timestamps
    end
  end
end
