import 'package:flutter/foundation.dart';

/// A class containing all string constants used across the app.
/// These strings help maintain consistency and make it easier to manage text content centrally.
@immutable
class Strings {
  // General app information
  static const appName = 'Loud Sound';
  static const welcomeToAppName = 'Welcome to ${Strings.appName}';
  static const loading = "Loading...";
  static const couldntFindAnything = "Couldn't find anything";
  static const signInWithGoogle = "Sign in with Google";
  static const signInAndListenToMusic = "Sign in and listen to music";
  static const uploadYourOwnMusic = "Upload your own music";
  static const likeAndCommentOnOthersMusic = "Like and comment on others music!";


  static const save = "Save";

  // Bottom navigation bar
  static const tracks = 'Tracks';
  static const search = 'Search';
  static const addTrack = 'Add Track';
  static const library = 'Library';
  static const overview = 'Overview';
  static const albums = 'Albums';
  static const playlists = 'Playlists';

  // Add track view
  static const addTrackView = 'Add Track';
  static const addAlbumView = 'Add Album';
  static const addTrackToAlbumView = 'Add track to album';
  static const createPlaylist = 'Create Playlist';
  static const youDontHaveAnyPlaylists = "You don't have any playlists";

  // Dialogs
  static const logOut = 'Log Out';
  static const areYouSureThatYouWantToLogOutOfTheApp =
      'Are you sure that you want to log out of the app?';
  static const cancel = 'Cancel';
  static const delete = 'Delete';
  static const areYouSureYouWantToDeleteThis =
      'Are you sure you want to delete this';
  static const comment = 'Comment';

  // Messages related to tracks
  static const youHaveNoTracks =
      'You have not made a track yet. Press either the audio-upload button at the top of the screen to upload your first track!';
  static const noTracksAvailable =
      "Nobody seems to have made any tracks yet. Why don't you take the first step and upload your first track?!";

  // Search-related messages
  static const enterYourSearchTerm =
      'Enter your search term to get started. You can search in the description of all posts available in the system';

  // Third-party integration
  static const google = 'Google';
  static const googleSignupUrl = 'https://accounts.google.com/signup';

  // Login and account-related messages
  static const logIntoYourAccount = 'Log into your account.';
  static const dontHaveAnAccount = "Don't have an account?\n";
  static const signUp = 'Sign up';
  static const orCreateAnAccountOn = ' or create an account on ';

  // Track interaction strings
  static const comments = 'Comments';
  static const writeYourCommentHere = 'Write your comment here...';
  static const checkOutThisTrack = 'Check out this track!';
  static const trackDetails = 'Track Details';
  static const track = 'track';
  static const pleaseWriteYourTrackNameHere = 'Please write your track name here';
  static const writeYourDescriptionHere = 'Write your description here...';
  static const person = 'person';
  static const people = 'people';
  static const likedThis = 'liked this';
  static const addCover = 'Add cover';
  static const trackWithoutDescription = 'This track has no description';
  static const description = "Description:";
  static const yourTracks = 'Your tracks';
  static const nowPlaying = "Now Playing";
  static const paused = "Paused";

  // Album
  static const album = 'Album';
  static const addAlbum = 'Add album';
  static const addTrackToAlbum = 'Add track to album';
  static const pleaseWriteYourAlbumNameHere = 'Please write your album name here';
  static const albumDetails = 'Album Details';
  static const albumTrackList = 'Album Track List';
  static const likedAlbums = 'Liked albums';
  static const yourAlbums = 'Your albums';

  // Likes
  static const likes = 'Likes';
  static const like = 'Like';
  static const yourLikes = 'Your likes';

  // Playlist
  static const playlist = 'Playlist';
  static const addToPlaylist = 'Add to Playlist';
  static const pleaseWriteYourPlaylistTitle= 'Please write your playlist title here';
  static const makePrivate = 'Make private';
  static const playlistDetails = 'Playlist Details';
  static const playlistTrackList = 'Playlist Track List';
  static const likedPlaylists = 'Liked playlists';
  static const yourPlaylists = 'Your playlists';
  static const removeFromPlaylist = 'Remove from playlist';

  // Comments-related message
  static const noCommentsYet =
      'Nobody has commented on this track yet. You can change that though, and be the first person who comments!';
  static const commentsDisabled = 'Comments Disabled';


  // Search input hint
  static const enterYourSearchTermHere = 'Enter your search term here';

  // Private constructor to prevent instantiation
  const Strings._();
}
