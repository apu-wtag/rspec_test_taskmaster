class Task < ApplicationRecord
  belongs_to :project
  validates :title, presence: true
  scope :completed, -> { where.not(completed_at: nil) }

  def mark_as_complete!
    update!(completed_at: Time.current)
  end
end
