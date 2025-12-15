class Post < ApplicationRecord
  belongs_to :user        # ← indispensable pour que @post.user fonctionne
  has_many :comments, dependent: :destroy

  validates :title, presence: true
end
