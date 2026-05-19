class FeedbacksController < ApplicationController
    # GET /feedbacks
    def index
      # URL'den gelen query parametrelerini servise iletiyoruz
      render json: FeedbackBlueprint.render(FeedbackService.list(params), view: :list_view)
    end

    # GET /feedbacks/:id
    def show
      render json: FeedbackBlueprint.render(FeedbackService.find_record(params[:id]), view: :detail_view)
    end

    # POST /feedbacks
    def create
      render json: FeedbackService.create(feedback_params), status: :created
    end

    # PATCH /feedbacks/:id
    def update
      render json: FeedbackService.update(params[:id], feedback_params)
    end

    # DELETE /feedbacks/:id
    def destroy
      FeedbackService.delete(params[:id])
      head :no_content
    end

    private

    # Güvenlik Duvarı: Strong Parameters
    def feedback_params
      params.permit(:customer_name, :email, :channel, :rating, :comment, :status)
    end
end
