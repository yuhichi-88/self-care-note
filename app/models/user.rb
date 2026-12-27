class User < ApplicationRecord
  belongs_to :character

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  before_validation :assign_initial_character, on: :create

  private

  def assign_initial_character
   if character_id.nil?
     self.character = Character.all.sample
   end
  end
end
