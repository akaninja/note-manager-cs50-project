class Label < BaseModel
  attr_accessor :name, :id
  attr_reader :created_at, :errors

  def initialize(attributes = {})
    @name = attributes[:name]
    @id = attributes[:id]
    @created_at = attributes[:created_at]
    @errors = []
  end

  def to_hash
    {
      id: @id,
      name: @name,
      created_at: @created_at
    }
  end

  def to_json
    to_hash.to_ json
  end

  def valid?
    validate_presence_of(:name)

    return false if @errors.any?

    true
  end

  def save
    return false unless valid?

    super
  end
end
