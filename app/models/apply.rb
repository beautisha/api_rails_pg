class Apply < ApplicationRecord
  belongs_to :geek
  belongs_to :job

  validates :job_id, :geek_id, presence: true
  validates :read, :invited, inclusion: { in: [ true, false ] }
end
