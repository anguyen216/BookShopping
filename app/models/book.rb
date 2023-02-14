class Book < ApplicationRecord
  has_many :reviews
  validates :name, presence: true
  validates :author, presence: true
  validates :publisher, presence: true
  validates :price, presence: true, numericality: {greater_than: 0}
  validates :stock, presence: true, numericality: {greater_than: 0,
                                                   only_integer: true}
end
