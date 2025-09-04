require 'rails_helper'

RSpec.describe Task, type: :model do
  describe "validations" do
    it{ should validate_presence_of(:title)}
  end
  describe "associations" do
    it{ should belong_to(:project)}
  end
  describe "scopes and methods" do
    let!(:completed_task) {create(:task, completed_at: Time.current)}
    let!(:incompleted_task) {create(:task, completed_at: nil)}
    describe ".completed" do
      it 'returns only completed tasks' do
        expect(Task.completed).to include(completed_task)
        expect(Task.completed).not_to include(incompleted_task)
      end
    end
    describe "#mark_as_completed" do
      it 'updates completed_at to the current time' do
        task = incompleted_task
        expect{task.mark_as_complete!}.to change{task.completed_at}.from(nil).to(be_a(Time))
      end
    end
  end
end
