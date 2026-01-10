# app/models/user.rb
class User < ApplicationRecord
  has_secure_password validations: false

  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :email, presence: true, 
                    uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, presence: true, length: { minimum: 6 }, if: :password_required?

  before_save :normalize_email

  # ✨ Hotwire broadcasts
  broadcasts_to ->(user) { :users }, inserts_by: :prepend

  def initials
    name.split.map(&:first).join.upcase[0..1]
  end

  private

  def normalize_email
    self.email = email.downcase.strip if email.present?
  end

  def password_required?
    new_record? || password.present?
  end
end
