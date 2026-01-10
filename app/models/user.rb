class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :rememberable, :omniauthable, omniauth_providers: %i[google_oauth2 twitter2]
  has_many :gears, dependent: :destroy
  has_many :packing_lists, dependent: :destroy

  def self.from_omniauth(auth)
    where(provider: auth.provider, uid: auth.uid).first_or_create do |user|
      user.email = auth.info.email.presence || "#{auth.uid}-#{auth.provider}@example.com"
      # Set a dummy encrypted_password to satisfy NOT NULL constraint in database
      # Since database_authenticatable is removed, we must set this manually
      user.encrypted_password = Devise.friendly_token[0, 20]
      
      # user.name = auth.info.name # assuming the user model has a name
      # user.image = auth.info.image # assuming the user model has an image
      # If you are using confirmable and the provider(s) you use validate emails, 
      # uncomment the line below to skip the confirmation emails.
      # user.skip_confirmation!
    end
  end
end
