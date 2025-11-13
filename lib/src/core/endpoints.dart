const endpoints = (
  launchData: (call: 'webapi.getLaunchData', v4: true),
  modules: 'content.getBrowseModules',
  search: (
    all: 'autocomplete.get',
    songs: 'search.getResults',
    albums: 'search.getAlbumResults',
    artists: 'search.getArtistResults',
    playlists: 'search.getPlaylistResults',
  ),
  radio: (
    featuredRadio: '__call=webradio.createFeaturedStation',
    artistRadio: '__call=webradio.createArtistStation',
    entityRadio: '__call=webradio.createEntityStation',
  ),
  songs: (id: 'song.getDetails'),
  albums: (id: 'content.getAlbumDetails'),
  playlists: (id: 'playlist.getDetails'),
  artists: (
    id: 'artist.getArtistPageDetails',
    songs: 'artist.getArtistMoreSong',
    albums: 'artist.getArtistMoreAlbum',
    topSongs: 'search.artistOtherTopSongs',
  ),
  lyrics: 'lyrics.getLyrics',
);
