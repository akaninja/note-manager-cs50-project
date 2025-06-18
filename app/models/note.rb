class Note < BaseModel
  attr_accessor :id, :title, :description, :completed, :created_at, :updated_at
  def initialize(attributes = {})
    @id = attributes[:id]
    @title = attributes[:title]
    @description = attributes[:description]
    @created_at = Time.now
    @updated_at = Time.now
  end

  def to_hash
    {
      id: @id,
      title: @title,
      description: @description,
      created_at: @created_at,
      updated_at: @updated_at
    }
  end

  def to_json
    to_hash.to_ json
  end
end
