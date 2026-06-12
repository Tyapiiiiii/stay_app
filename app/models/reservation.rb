class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  # 必須入力
  validates :checkin_date, presence: true
  validates :checkout_date, presence: true
  validates :number_of_people, presence: true, numericality: { greater_than_or_equal_to: 1 }

  # カスタムバリデーション
  validate :checkin_date_cannot_be_in_the_past
  validate :checkout_date_must_be_after_checkin_date

  private

  # チェックイン日が本日以降か
  def checkin_date_cannot_be_in_the_past
    if checkin_date.present? && checkin_date < Date.today
      errors.add(:checkin_date, "は本日以降の日付を選択してください")
    end
  end

  # チェックアウト日がチェックイン日より後か
  def checkout_date_must_be_after_checkin_date
    if checkin_date.present? && checkout_date.present? && checkout_date <= checkin_date
      errors.add(:checkout_date, "はチェックイン日以降の日付を選択してください")
    end
  end
end