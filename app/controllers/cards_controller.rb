class CardsController < ApplicationController
  def create
    @card = Board::Card.create board_column_id: params[:column_id], resource: Message.create(title: "New message", body: "New body")
  end

  def update
    @card = Board::Card.find(params[:id])
    @card.resource.update(card_params)
    respond_to do |format|
      format.turbo_stream
    end
  end

  def destroy
    @card = Board::Card.find(params[:id])
    @card.destroy
    respond_to do |format|
      format.turbo_stream
    end
  end

  private

  def card_params
    params.permit(:title, :body)
  end
end
