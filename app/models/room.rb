class Room < ApplicationRecord
  belongs_to :user
  has_one_attached :image 
  has_many :reservations, dependent: :destroy

  # バリデーション
  validates :name, presence: true
  validates :introduction, presence: true
  validates :address, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 1 }
end