class Post < ApplicationRecord
  belongs_to :user  # Author

  has_many :comments, dependent: :destroy

  validates :title, :body, presence: true
  validate :must_have_at_least_one_tag

  private

  def must_have_at_least_one_tag
    errors.add(:tags, "must have at least one tag") if tags.blank? || tags.empty?
  end
end
