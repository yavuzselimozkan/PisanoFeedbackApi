class FeedbackService
    # Listeleme ve Filtreleme
    # self burada static gibi çalışır
    def self.list(filters = {})
      # En yeni kayıtlar en üstte sıralanacak
      feedbacks = Feedback.order(created_at: :desc)

      # Gelen parametrelere göre filtreleri zincirliyoruz
      feedbacks = feedbacks.where(status: filters[:status]) if filters[:status].present?
      feedbacks = feedbacks.where(channel: filters[:channel]) if filters[:channel].present?
      feedbacks = feedbacks.where(rating: filters[:rating]) if filter[:rating].present?

      feedbacks
    end

    # Create
    def self.create(params)
      feedback = Feedback.new(params)

      if feedback.save
        { success: true, data: feedback   }
      else
        { success: false, errors: feedback.errors.full_message }
      end
    end

    # GetById
    def self.find(id)
      Feedback.find_by(id: id)
    end

    # Update
    def self.update(id, params)
      feedback = find(id)

      if feedback.update(params)
        { success: true, data: feedback }
      else
        { success: false, data: feedback.errors.full_messages }
      end
    end

    # Delete
    def self.delete(id)
      feedback = find(id)
      return false unless feedback

      feedback.destroy
      true
    end
end
