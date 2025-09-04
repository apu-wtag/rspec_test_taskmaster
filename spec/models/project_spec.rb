require 'rails_helper'

RSpec.describe Project, type: :model do
  describe "validations" do
    it{ should validate_presence_of(:title)}
    it{ should validate_presence_of(:description)}
    it{ should validate_length_of(:description).is_at_least(20)}
  end
  describe "associations" do
    it{ should belong_to(:user)}
    it{ should have_many(:tasks).dependent(:destroy)}
  end
end
