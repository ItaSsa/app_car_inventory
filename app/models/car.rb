class Car < ApplicationRecord
    #validates_presence_of :model, :year, :color, :is_selling
  validates :model, :year, :color, presence: true
  validates :is_selling, inclusion: { in: [true, false] }

end
