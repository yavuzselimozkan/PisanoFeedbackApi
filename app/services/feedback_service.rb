class FeedbackService
    # Listeleme ve Filtreleme
    # self burada static gibi çalışır
    def self.list(filters = {})
      # En yeni kayıtlar en üstte sıralanacak
      feedbacks = Feedback.order(created_at: :desc)

      # Gelen parametrelere göre filtreleri zincirliyoruz
      feedbacks = feedbacks.where(status: filters[:status]) if filters[:status].present?
      feedbacks = feedbacks.where(channel: filters[:channel]) if filters[:channel].present?
      feedbacks = feedbacks.where(rating: filters[:rating]) if filters[:rating].present?

      feedbacks
    end

    # Create
    def self.create(params)
      feedback = Feedback.new(params)

      # save! başarısız olursa RecordInvalid fırlatır, ApplicationController yakalar.
      feedback.save!
      feedback
    end

    # GetById
    def self.find_record(id)
      # find_by başarısız olursa nil döner. find ile aramamız lazım, bulamazsa RecordNotFound fırlatır.
      Feedback.find(id)
    end

    # Update
    def self.update(id, params)
      feedback = find_record(id)
      feedback.update!(params)
      feedback
    end

    # Delete
    def self.delete(id)
      feedback = find_record(id)
      feedback.destroy!
      true
    end
end
