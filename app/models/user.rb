# app/models/user.rb
class User < ApplicationRecord
  has_secure_password
  
  # validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  # validates :email, presence: true, 
  #                   uniqueness: { case_sensitive: false },
  #                   format: { with: URI::MailTo::EMAIL_REGEXP }
  
  # before_save :normalize_email
  
  # ✨ Hotwire broadcasts
  broadcasts_to ->(user) { :users }, inserts_by: :prepend
  
  # def initials
  #   name.split.map(&:first).join.upcase[0..1]
  # end
  
  # private
  
  # def normalize_email
  #   self.email = email.downcase.strip if email.present?
  # end
end
