# TODO: Transform Flutter Counter App to Podcast Player App

- [x] Update app title to 'Podcast Player' in MaterialApp
- [x] Create a simple Podcast model class with title and url fields
- [x] In _MyHomePageState, add state variables: List<Podcast> podcasts, TextEditingController for search, controllers for add form (title and url), and a Set<String> for playing podcasts
- [x] Replace counter logic with podcast management methods: addPodcast, getFilteredPodcasts, togglePlay
- [x] Update UI in build method: Change AppBar title to 'Podcast Player'
- [x] Update body to Column with: Search TextField, Add Podcast Form (two TextFields and button), ListView for filtered podcasts with play buttons
- [x] Add interactivity: Search filters list in real-time, Add button validates and adds podcast, Play button toggles play state
