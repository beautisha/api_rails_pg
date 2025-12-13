class Job < ApplicationRecord
  belongs_to :company
  has_many :applies

  validates :name, :place, :company_id, presence: true
end
