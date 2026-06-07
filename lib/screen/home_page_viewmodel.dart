import 'package:flutter/material.dart';

import 'home_page_state.dart';

class HomePageViewModel extends ChangeNotifier {
  static const int numeroMagico = 42;
  HomePageState _state = const HomePageState();
  HomePageState get state => _state;

  void reiniciarJuego() {
    _state = const HomePageState();
    notifyListeners();
  }

  void evaluateGuess(String input) {
    final guess = int.tryParse(input.trim());
    if (guess == null) {
      _state = _state.copyWith(message: 'Introduce un número válido.');
      notifyListeners();
      return;
    }

    final attempts = _state.attempts + 1;

    if (guess == numeroMagico) {
      _state = _state.copyWith(
        attempts: attempts,
        lastDifference: 0,
        message: '¡Has encontrado el número mágico en $attempts intentos!',
      );
      _state = _state.copyWith(restarting: true);
      Future.delayed(const Duration(seconds: 2), () {
        reiniciarJuego();
      });
    } else {
      final diff = (numeroMagico - guess).abs();
      final previousDifference = _state.lastDifference;
      String message;
      if (previousDifference == null) {
        message = 'No es el número.';
      } else if (diff < previousDifference) {
        message = 'Te acercas.';
      } else if (diff > previousDifference) {
        message = 'Te alejas.';
      } else {
        message = 'Misma distancia.';
      }

      _state = _state.copyWith(
        attempts: attempts,
        lastDifference: diff,
        message: message,
      );
    }

    notifyListeners();
  }
}
