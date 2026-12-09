# SalaConnect

## Lab Activity 4A: Discussion

For Lab Activity 4A, I added a reusable detail screen that opens when a post
card or notification is tapped. The detail screen displays the selected
author, post text, date, and optional post image. Its Like button increments
the displayed like count immediately. Notification avatars use a provided
profile image when available and show a person icon when no profile image is
set. I also renamed the app from its Facebook replication label to SalaConnect
in the app title, home screen, and Android launcher label.

## Lab Activity 3: Discussion

For Lab Activity 3A, I added a reusable profile screen and kept the existing news feed and notifications as part of the same app navigation. The former `NewsFeedCard` was renamed to `PostCard` and reused in both the feed and profile Posts tab. `CustomButton` centralizes outlined, text, and elevated button styles, while `CustomInfo` and `CustomInfoCard` provide the renamed reusable notification structure.

The profile screen uses `TabBar` and `TabBarView` for Posts, About, and Photos. The Photos tab uses `GridView.builder` to generate a responsive photo grid from repeated image assets. News feed and notification image fields accept asset paths or network URLs; empty values use a placeholder, and failed asset/network loads also fall back to an icon or neutral container.

The main challenge was preserving the existing app behavior while introducing new file names and navigation destinations. I addressed this by keeping the existing data structures and replacing only the required classes, imports, and profile page integration. The reusable widgets reduced repeated layout code and made the profile, post, and notification sections easier to maintain.

A new Flutter project.

## Lab Activity 2: Discussion

For the post feed, I used a `List<Map<String, Object>>` containing 10 post records, with each record storing the user name, content, date, number of reactions, number of comments, and an optional image asset. `ListView.builder` generates a `NewsFeedCard` for each record instead of creating every card manually. This approach reduces repeated code and makes the feed easier to update because a post can be added or modified by changing only the list. The `NewsFeedCard` receives the selected post values through constructor parameters, allowing the same widget to produce different results. It checks `hasImage` and displays either an asset image, a network image, or a placeholder when no valid image is available.

For notifications, I created a `NotificationItem` model and a reusable `NotificationCard` widget. The 20 notification records are stored in a list and displayed using `ListView.separated`, which efficiently creates notification rows and automatically separates them with a divider. The `isUnread` property controls the notification background, icon, and unread indicator. Read notifications use a transparent background and a normal bell icon, while unread notifications use a light-blue background, an active bell icon, and a colored dot.

The screens are managed by `HomeScreen`, which uses a `PageController` and a selected-index state value to switch among the News Feed, Notifications, Friends, and Menu pages. Its bottom navigation updates the selected index, changes the `AppBar` title, and animates the `PageView` to the selected page. The app palette was centralized in `constants.dart`, which made it easier to apply consistent blue colors throughout the feed and notification widgets.

One challenge was keeping the list code flexible while correctly passing optional and required values to widgets. I addressed this by using explicit casts for post map values and passing image data separately to `NewsFeedCard`. Another challenge was maintaining a consistent layout while notification records varied in unread status and content length. Creating separate model and card classes resolved this by keeping data and presentation apart. The responsive spacing in `NewsFeedCard` and the reusable widget structure also helped avoid layout repetition and make the interface easier to maintain.

## Lab Activity 1: Discussion

Sa `newsfeed_card.dart`, gumagamit ang `NewsFeedCard` ng `hasImage` para malaman
kung magpapakita ng image area. Kapag `false` ito, hindi idinadagdag sa card ang
larawan kaya nananatiling maayos ang layout. Kapag `true`, ipinapakita ang
larawan mula sa `imageUrl`; kung walang URL o hindi ma-load ang larawan,
placeholder icon ang ipinapakita. Dahil dito, iisang card widget ang puwedeng
gamitin sa post na may larawan at sa post na walang larawan.
