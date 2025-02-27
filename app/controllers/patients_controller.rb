class PatientsController < ApplicationController
  before_action :set_patient, only: [:show, :generate_pdf]

  def generate_pdf
    pdf = Prawn::Document.new
    pdf.text "Patient Medical Report", size: 18, style: :bold
    pdf.move_down 10
    pdf.text "Name: #{@patient.first_name} #{@patient.last_name}", size: 14
    pdf.text "Condition: #{@patient.condition}", size: 14
    send_data pdf.render, filename: "medical_report.pdf", type: "application/pdf", disposition: "inline"
  end

  private

  def set_patient
    @patient = Patient.find(params[:id])
  end
end
