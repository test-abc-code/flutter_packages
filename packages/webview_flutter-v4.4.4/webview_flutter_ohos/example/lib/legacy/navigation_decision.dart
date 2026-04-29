enum NavigationDecision {
  navigate,
  prevent,
}

class NavigationDecisionImpl {
  static NavigationDecision navigate() => NavigationDecision.navigate;
  static NavigationDecision prevent() => NavigationDecision.prevent;
}