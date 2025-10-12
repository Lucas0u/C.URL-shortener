class Link < ApplicationRecord
  belongs_to :user

  validates :original_url, presence: true, format: { with: /\Ahttps?:\/\/.+\z/, message: "must start with http:// or https://" }
  validates :code, presence: true, uniqueness: true

  before_validation :generate_code, on: :create

  private

  def generate_code
    return if code.present?

    loop do
      # gera 6 caracteres alfanuméricos — ajuste o tamanho se quiser
      self.code = SecureRandom.alphanumeric(6).downcase
      break unless self.class.exists?(code: code)
    end
  end
end
