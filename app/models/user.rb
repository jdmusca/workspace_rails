class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable 

  # Relations
  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_one_attached :avatar

  # Validations
  validate :avatar_is_image, if: :avatar_attached?

  private

  def avatar_attached?
    avatar.attached?
  end

  def avatar_is_image
    unless avatar.content_type.start_with?('image/')
      errors.add(:avatar, "doit être une image (JPG, PNG, GIF, WebP)")
    end
  end
end
