# DELOS SANTOS, MA. JAZMINE A.

Lab Activity 1: Discussion 
Laboratory Discussion: Discuss how you integrate the Image to the newsfeed_card.dart and make it dynamic

- I integrated the image into NewsfeedCard by creating a separate reusable widget called PostImage. Rather than displaying the image directly within the newsfeed card, I created a dedicated post_image.dart file to manage how the image is displayed. The PostImage widget uses an imagePath parameter to specify which image will appear. I then imported the widget into newsfeed_card.dart and placed it inside the Column that contains the post content. To control whether an image is displayed, I used a conditional statement based on the hasImage property. When hasImage is true, the PostImage widget is shown. Otherwise, it returns SizedBox.shrink(), which means no image will be displayed.

-------------------------

Lab Activity 2: Discussion 
Laboratory Discussion: Discuss how you manage to do the posts and the notification efficiently. Also, how you’ve accomplished the enhancement, state the challenges, and how you address them.

How did you manage to do the posts and the notification efficiently
- I managed the posts and notifications by creating reusable widgets, making it easier to add new posts and notifications without repeating the same lines of code. This means that I only needed to change the content and details whenever it was necessary.

How did you accomplish the enhancement?
- I added an interactive like button where the number of likes increases by 1 and decreases by 1 when clicked. I also made the post dates automatic, allowed post images to be optional, added more navigation items such as Friends, and made the AppBar title change depending on the selected page as per the enhancement instructions.

State the challenges and how you addressed them.
- One challenge was organizing the different widgets and making sure they worked properly together. I addressed this by separating them into individual files and using imports to connect them.

-------------------------

Lab Activity 3: Discussion
Laboratory Discussion: Discuss how you integrate the widgets into another screen. What are the challenges that you’ve encountered and how you addressed it.

- For integrating the widgets into another screen, I reused the previously created widgets, PostCard and CustomInfo, in the Profile screen. This made it easier to display profile posts and personal information without having to recreate the same layouts. I only needed to change the content and image paths for each widget.

- I used CustomScrollView and SliverGrid.count to arrange the images into a two-column grid. This helped make the photos section more organized and consistent with the rest of the Profile screen for the photos part.

- One challenge was making the existing widgets work properly with the Profile screen. Some parameters from the previous implementation did not match the updated widget constructors. I addressed this by checking the required parameters, updating the widget calls, and making sure the correct image paths were used.

-------------------------

Lab Activity 4: Discussion

Enhancements that were added:
- Made post cards clickable that allows users to open any post, similar to the added features (DetailScreen).
- Added an interactive like button for DetailScreen in Notificatiosn that updates the count when clicked.
- Updated image loading for Notifications to show a user avatar/profile icon as profile pictures as there was a problem with the given source code that prevented this from happening.

-------------------------