class NavigationRequest {
  NavigationRequest({
    required this.url,
    required this.isForMainFrame,
  });

  final String url;
  final bool isForMainFrame;
}