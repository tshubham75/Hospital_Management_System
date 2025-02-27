class RoomsController < ApplicationController
  def export_csv
    @rooms = Room.all

    respond_to do |format|
      format.csv do
        header['Content-Disposition'] = "attachment; filename=\"room_utilization_report.csv"
        headers['Content-Type'] ||= 'text/csv'
      end
    end
end
