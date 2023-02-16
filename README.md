# README

## Link to the Deployed Application
```
[http://152.7.177.6:3000/](http://152.7.177.6:3000/)
```

## Admin login 
* email: admin@gmail
* password: 1234

__Note__
* For this version of the app, we decided to make Admin a special user
* Thus, Admin shares the majority of views and actions with regular users
* Special actions and views reserved for Admin are guarded by checks
* Admin user is created through database in RubyMine with the above login info

## Setting Up
* Clone this repository<br>
```
https://github.ncsu.edu/anguyen9/BookShopping.git
```
* Go to the directory<br>
```
BookShopping
```
* Install required gems
```
bundle install
```
* Run the database migration to your system
```
rails db:migrate
```
* Run the seed to get the required data
```
rails db:seed
```
* Finally, run the server and open the localhost in your browser
```
rails s
```

## Login and Sign-up
* Initial page starts with `login` and `sign-up` buttons
* `login` requires email and password
* `sign-up` required info is indicated on the page
* After `sign-up` user will need to login again to access main page

## User and Admin actions

### User
* Has `View profile`
  * Can view/edit/destroy personal account
  * View: `View profile`
  * Edit: `View profile` > `edit` > `update user`
  * destroy: `view profile` > `delete`
  * At any point, `view` will take back to the `view profile page`
  * `home page` takes to main page after login
  * View reviews written by themselves through `view profile` from main page
* Has `View all books`
  * Can `search` for books using `author`
  * Can `search` for books using `name` of book
  * Can `search` for books using `rating` of book
  * view book details through `view all books` > `show`
  * View book reviews through `view all books` > `show` > `reviews`
  * Purchase book throuhg `view all books` > `purchase`
* Can write/edit/destroy `reviews` by doing
  * `view all books` > `show` a book > `reviews` > `write a new review`
  * Can only edit/destroy reviews written by themselves through
    * `view all books` > `show` > `reviews` > `show this review` > `edit/destroy this review` (if available)
    * or `view profile` > under reviews given > `show this review` > `edit/destroy this review`
* Has `View purchase history`
  * view details of purchase history through `view purhcase history` > `show`
* Has `logout`

### Admin
* Has all of the above views except for `Purchase history`
* Admin can view/edit their own profile, through `view profile`
  * Can __ONLY__ change `name` and `email`
  * Cannot destroy admin account
* Has `View all profiles` - includes profiles of all registered users
  * Can `view/edit/destroy` current profile
  * Create `new user` profile
* Can `view all books`
  * Can `Add new books`
  * Can delete a book through `view all books` > `show` > `delete this book`
  * Can edit a book through `view all books` > `show` > `edit this book`
