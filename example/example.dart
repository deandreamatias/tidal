import 'package:tidal/tidal.dart';

void main(List<String> args) async {
  // Declare your Tidal api credentials.
  // This is just an example, store your credentials safely.
  final tidalClientId = String.fromEnvironment('TIDAL_CLIENT_ID');
  final tidalClientSecret = String.fromEnvironment('TIDAL_CLIENT_SECRET');

  // Setup the tidal client.
  final tidal = await Tidal.initialize(
    clientId: tidalClientId,
    clientSecret: tidalClientSecret,
  );

  // Fetch a specific artist.
  final jayzResponse = await tidal.artist.getSingleArtist(
    id: "7804",
    countryCode: "US",
  );

  print("${jayzResponse.data.attributes?.name}\n");

  // Fetch multiple artists with their IDs.
  final multipleArtistsResponse = await tidal.artist.getMultipleArtists(
    ids: ["7804", "1566"],
    countryCode: "US",
  );

  print("${multipleArtistsResponse.data}\n");

  // Fetch a song by its ID.
  final imThatGirlResponse = await tidal.track.getSingleTrack(
    id: "251380837",
    countryCode: "US",
  );

  print("${imThatGirlResponse.data.attributes?.title}\n");

  // Fetch an album.
  final renaissanceResponse = await tidal.album.getSingleAlbum(
    albumId: "251380836",
    countryCode: "US",
  );

  print("${renaissanceResponse.data.attributes?.title}\n");

  // Fetch a video.
  final killJayZVideoResponse = await tidal.video.getSingleVideo(
    id: "75623239",
    countryCode: "US",
  );

  print("${killJayZVideoResponse.data.attributes?.title}\n");

  // Search something.
  final searchResult = await tidal.search.searchForCatalogItems(
    query: "jay z",
    countryCode: "US",
  );

  print("${searchResult.data.relationships}\n");

  // You can retrieve similar artists for a given artist.
  final similarArtistsResponse =
      await tidal.artist.getSimilarArtistsForGivenArtist(
    id: "7804",
    countryCode: "US",
  );

  print("${similarArtistsResponse.data}\n");

  // Make sure to dispose the client when you're done.
  tidal.dispose();
}
