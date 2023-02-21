require 'test_helper'

class BooksControllerTest < ActionDispatch::IntegrationTest
  setup do
    # host! 'localhost:3000'
    @book = books(:two)
    @update = {
      name: "new book",
      author:"unknown",
      id: 4,
      publisher: "penguin",
      price: 2,
      quantity: 10
    }
    # login_as_admin
    @user = users(:one)
    sign_in @user
  end

  test "should get index" do
    post login_path, params: { user: { username: @user.username, password: '1234' } }
    get books_url
    puts "=== Request URL: #{books_url} ==="
    puts "=== Response code: #{response.code} ==="
    puts "=== Response body: #{response.body} ==="
    assert_response :success
  end

  # test "should get index" do
  #   get books_url
  #   assert_response :success
  #   # assert_not_nil assigns(:books)
  # end

  # test "should get new" do
  #   get new_book_url
  #   assert_response :success
  # end
  #
  # # test "should create product" do
  # #   # login_as_admin
  # #   assert_difference('Book.count') do
  # #     post :create, book: @update
  # #   end
  # #
  # #   assert_redirected_to book_url(Book.last)
  # # end
  #
  # test "should show product" do
  #   get book_url(@book)
  #   assert_response :success
  # end
  #
  # test "should get edit" do
  #   get edit_book_url(@book)
  #   assert_response :success
  # end
  #
  # test "should update product" do
  #   patch book_url(@book), params: { book: { name: @book.name, author: @book.author, publisher: @book.publisher, price: @book.price, id: @book.id, quantity: @book.quantity } }
  #   assert_redirected_to book_url(@book)
  # end
  #
  # test "should destroy product" do
  #   assert_difference('Book.count', -1) do
  #     delete book_url(@book)
  #   end
  #
  #   assert_redirected_to books_url
  # end
end
