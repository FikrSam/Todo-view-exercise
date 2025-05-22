require 'rails_helper'

RSpec.describe Todo, type: :model do
  it "is valid with valid attributes" do
    todo = Todo.new(title: "Test task", status: "pending")
    expect(todo).to be_valid
  end

  it "is not valid without a title" do
    todo = Todo.new(status: "pending")
    expect(todo).not_to be_valid
  end

  it "is not valid with an invalid status" do
    todo = Todo.new(title: "Test task", status: "invalid")
    expect(todo).not_to be_valid
  end
end
