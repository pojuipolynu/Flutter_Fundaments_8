enum AppPages {
  welcome('/'),
  commentResult('/result');

  const AppPages(this.path);
  final String path;
}