# Lab 1A Boilerplate: File Structuring | Design Pattern

I integrated the image into `newsfeed_card.dart` by adding an image widget inside the news feed card. To make it dynamic, I used a condition to check whether the news item has an image or not. If an image is available, it will be displayed using `Image.network()`. If there is no image, the card will still display its other contents without showing an empty image space.

This makes the news feed card more flexible because it can handle posts with or without images. It also improves the appearance of the application and provides a better user experience.
