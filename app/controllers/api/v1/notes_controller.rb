class Api::V1::NotesController < ApplicationController
  before_action :set_book

  def create
    @note = @books.notes.build(note_params)

    if @note.save
      render json: @note, status: :created
    else
      render json: { errors: @note.errors }, status: :unprocessable_entity
    end
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end

  def note_params
    params.require(:note).permit(:content)
  end
end
