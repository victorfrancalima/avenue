class Climate < ApplicationRecord
  validates :zip_code, presence: true
end
