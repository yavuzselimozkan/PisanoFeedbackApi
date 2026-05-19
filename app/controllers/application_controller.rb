class ApplicationController < ActionController::API
  # rescue_from ile yakalanan hatalar burada ele alınır.

  rescue_from StandardError, with: :handle_internal_error

  # Kayıt bulunamadığında 404 döner
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  # Validasyon kurallarına uymadığında 422 döner
  rescue_from ActiveRecord::RecordInvalid, with: :record_invalid

  # Parametre eksik gönderildiğinde 400
  rescue_from ActionController::ParameterMissing, with: :parameter_missing

  private

  def handle_internal_error(exception)
    Rails.logger.error(exception.message)
    Rails.logger.error(exception.backtrace.join("\n"))

    render json: {
      error: "Unexpected error occured.",
      status: 500
    }, status: :internal_server_error
  end

  def record_not_found(exception)
    render json: { error: "#{exception.model} not found." }, status: :not_found
  end

  def record_invalid(exception)
    render json: { errors: exception.record.errors.full_messages }, status: :unprocessable_entity
  end

  def parameter_missing(exception)
    render json: { error: "Missing Parameter: #{exception.param}" }, status: :bad_request
  end
end
