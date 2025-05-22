class TodosController < ApplicationController
  before_action :set_todo, only: %i[ show edit update destroy ]
  before_action :track_visits  # Apply to all actions now

  # GET /todos or /todos.json
  def index
    @todos = Todo.all
  end

  # GET /todos/1 or /todos/1.json
  def show
  end

  # GET /todos/new
  def new
    @todo = Todo.new
  end

  # GET /todos/1/edit
  def edit
  end

  # POST /todos or /todos.json
  def create
    @todo = Todo.new(todo_params)

    respond_to do |format|
      if @todo.save
        format.html { redirect_to @todo, notice: "Todo was successfully created." }
        format.json { render :show, status: :created, location: @todo }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @todo.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /todos/1 or /todos/1.json
  def update
    respond_to do |format|
      if @todo.update(todo_params)
        format.html { redirect_to @todo, notice: "Todo was successfully updated." }
        format.json { render :show, status: :ok, location: @todo }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @todo.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /todos/1 or /todos/1.json
  def destroy
    @todo.destroy!

    respond_to do |format|
      format.html { redirect_to todos_path, status: :see_other, notice: "Todo was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

    def set_todo
      @todo = Todo.find(params[:id])
    end

    def todo_params
      params.require(:todo).permit(:title, :description, :status)
    end

    def track_visits
      # Last visited
      @last_visited = session[:last_visited]
      session[:last_visited] = Time.current

      # Global visit counter
      session[:visit_count] ||= 0
      session[:visit_count] += 1
      @visit_count = session[:visit_count]

      # Page-specific visit counter
      session[:page_visits] ||= {}
      session[:page_visits][request.path] ||= 0
      session[:page_visits][request.path] += 1
      @page_visit_count = session[:page_visits][request.path]

      # Greeting based on time
      hour = Time.current.hour
      @greeting =
        if hour < 12
          "Good morning"
        elsif hour < 18
          "Good afternoon"
        else
          "Good evening"
        end
    end
end
