
# view dir名 → controller名
# view file名 -> Action名
class WhiteListsController < ApplicationController
  before_action :set_white_list, only: %i[ show edit update destroy ]

  # GET /white_lists or /white_lists.json
  def index
    @white_lists = WhiteList.all
  end

  # GET /white_lists/1 or /white_lists/1.json
  # 詳細表示画面
  def show
  end

  # GET /white_lists/new
  # 新規登録画面の表示
  def new
    @white_list = WhiteList.new
  end

  # GET /white_lists/1/edit
  # 編集画面の表示
  def edit
  end

  # POST /white_lists or /white_lists.json
  # 新規登録処理 -> 詳細画面を表示
  def create
    @white_list = WhiteList.new(white_list_params)

    respond_to do |format|
      if @white_list.save
        format.html { redirect_to @white_list, notice: "White list was successfully created." }
        format.json { render :show, status: :created, location: @white_list }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @white_list.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /white_lists/1 or /white_lists/1.json
  # 更新処理をして詳細画面を表示
  def update
    respond_to do |format|
      if @white_list.update(white_list_params)
        format.html { redirect_to @white_list, notice: "White list was successfully updated." }
        format.json { render :show, status: :ok, location: @white_list }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @white_list.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /white_lists/1 or /white_lists/1.json
  def destroy
    @white_list.destroy

    respond_to do |format|
      format.html { redirect_to white_lists_path, status: :see_other, notice: "White list was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_white_list
      @white_list = WhiteList.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def white_list_params
      params.require(:white_list).permit(
        :domain,
        :schema,
        :enabled
        )
    end
end
