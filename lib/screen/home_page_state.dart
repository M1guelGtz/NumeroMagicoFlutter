class HomePageState {
  final int attempts;
  final int? lastDifference;
  final String message;
  final bool restarting;

  const HomePageState({
    this.attempts = 0,
    this.lastDifference,
    this.message = '¡Encuentra el número mágico!',
    this.restarting = false,
  });

  static const Object _sentinel = Object();

  HomePageState copyWith({
    int? attempts,
    Object? lastDifference = _sentinel,
    String? message,
    bool restarting= false,
  }) {
    return HomePageState(
      attempts: attempts ?? this.attempts,
      lastDifference: lastDifference == _sentinel
          ? this.lastDifference
          : lastDifference as int?,
      message: message ?? this.message,
      restarting: restarting,
    );
  }
}
