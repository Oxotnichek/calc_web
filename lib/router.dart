import 'package:go_router/go_router.dart';

import 'logic/calculator.dart';
import 'logic/currency.dart';
import 'screens/calculator_screen.dart';
import 'screens/converter_screen.dart';
import 'screens/home_screen.dart';
import 'screens/not_found_screen.dart';
import 'screens/result_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/calculator',
      builder: (context, state) => const CalculatorScreen(),
      routes: [
        GoRoute(
          path: 'result',
          builder: (context, state) {
            final q = state.uri.queryParameters;
            final result = calculate(q['a'], q['op'], q['b']);
            final expression = '${q['a'] ?? '?'} ${q['op'] ?? '?'} ${q['b'] ?? '?'}';

            return switch (result) {
              CalcSuccess(:final value) => ResultScreen(
                  title: 'Результат вычисления',
                  expression: expression,
                  successText: CalcSuccess(value).formatted,
                  errorText: null,
                  backPath: '/calculator',
                ),
              CalcFailure(:final message) => ResultScreen(
                  title: 'Результат вычисления',
                  expression: expression,
                  successText: null,
                  errorText: message,
                  backPath: '/calculator',
                ),
            };
          },
        ),
      ],
    ),
    GoRoute(
      path: '/converter',
      builder: (context, state) => const ConverterScreen(),
      routes: [
        GoRoute(
          path: 'result',
          builder: (context, state) {
            final q = state.uri.queryParameters;
            final result = convertCurrency(
              rawAmount: q['amount'],
              fromCode: q['from'],
              toCode: q['to'],
            );

            return switch (result) {
              ConvertSuccess success => ResultScreen(
                  title: 'Результат конвертации',
                  expression: success.expression,
                  successText: '${success.formatted} ${success.to}',
                  errorText: null,
                  backPath: '/converter',
                ),
              ConvertFailure(:final message) => ResultScreen(
                  title: 'Результат конвертации',
                  expression:
                      '${q['amount'] ?? '?'} ${q['from'] ?? '?'} → ${q['to'] ?? '?'}',
                  successText: null,
                  errorText: message,
                  backPath: '/converter',
                ),
            };
          },
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) =>
      NotFoundScreen(location: state.uri.toString()),
);
