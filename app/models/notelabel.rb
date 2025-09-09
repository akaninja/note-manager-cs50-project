class Notelabel < BaseModel
  attr_accessor :note_id, :id, :label_id
  attr_reader :created_at, :errors

  def initialize(attributes = {})
    @note_id = attributes[:note_id]
    @label_id = attributes[:label_id]
    @id = attributes[:id]
    @created_at = attributes[:created_at]
    @errors = []
  end

  def to_hash
    {
      id: @id,
      note_id: @note_id,
      label_id: @label_id,
      created_at: @created_at
    }
  end

  def to_json
    to_hash.to_json
  end

  def valid?
    validate_presence_of(:note_id, :label_id)

    return false if @errors.any?

    true
  end

  def save
    return false unless valid?

    super
  end
end

