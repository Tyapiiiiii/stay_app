class Room < ApplicationRecord
  belongs_to :user
  has_one_attached :image # 施設画像用

  # バリデーション
  validates :name, presence: true
  validates :introduction, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 1 }
  validates :address, presence: true
end