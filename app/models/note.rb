class Note < BaseModel
  attr_accessor :id, :title, :description, :completed
  attr_reader :created_at, :errors

  def initialize(attributes = {})
    @id = attributes[:id]
    @title = attributes[:title]
    @description = attributes[:description]
    @errors = []
  end

  def to_hash
    {
      id: @id,
      title: @title,
      description: @description,
      created_at: @created_at,
    }
  end

  def valid?
    validate_presence_of(:title, :description)

    return false if @errors.any?

    true
  end

  def save
    return false unless valid?

    super
  end
end
