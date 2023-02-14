# README

## Admin login 
* email: Admin@gmail
* password: 1234

__Note__
* For this version of the app, we decided to make Admin a special user
* Thus, Admin shares the majority of views and actions with regular users
* Special actions and views reserved for Admin are guarded by checks
* Admin user is created through database in RubyMine with the above login info

## Login and Sign-up
* Initial page starts with `login` and `sign-up` buttons
* `login` requires email and password
* `sign-up` required info is indicated on the page
* After `sign-up` user will need to login again to access main page

## User and Admin homepage

### User
* Has `View profile`
  * Can view/edit/destroy personal account
  * View: `View profile`
  * Edit: `View profile` > `edit` > `update user`
  * destroy: `view profile` > `delete`
  * At any point, `view` will take back to the `view profile page`
  * `home page` takes to main page after login
* Has `View all books`
* Has `View purchase history`
* Has `logout`

### Admin
* Has all of the above views except for `Purchase history`
* Admin can view/edit their own profile, through the link above
  * Can __ONLY__ change `name` and `email`
  * Cannot destroy admin account
* Has `View all profiles` - includes profiles of all registered users
  * Can view/edit/destroy current profile
  * Create new user profile