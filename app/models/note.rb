class Note
  attr_accessor :id, :title, :description, :completed, :created_at, :updated_at
  def initialize(attributes = {})
    @id = attributes[:id]
    @title = attributes[:title]
    @description = attributes[:description]
    @completed = false
    @created_at = Time.now
    @updated_at = Time.now
  end

  def to_ json
    {
      id: @id,
      title: @title,
      description: @description,
      completed: @completed,
      created_at: @created_at,
      updated_at: @updated_at
    }.to_ json
  end
end
