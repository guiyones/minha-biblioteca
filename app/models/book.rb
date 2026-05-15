class Book < ApplicationRecord
  has_many :notes, dependent: :destroy

  enum :status, { quero_ler: 0, lendo: 1, lido: 2 }, default: :quero_ler

  validates :title, presence: true
  validates :author, presence: true
end
