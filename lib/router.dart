import 'package:flutter/material.dart';
import 'package:flutter_application_1/login_page.dart';
import 'package:go_router/go_router.dart';
// Importe suas telas aqui:
import 'main.dart'; // Para acessar a tela Home que vamos criar ou usar a Calculadora
import 'lista_pagamentos.dart';
import 'calculadora_imc.dart';
import 'menu_page.dart';
import 'dashboard_page.dart';

// Configuração das Rotas (Igual ao web.php do Laravel)
final GoRouter router = GoRouter(
  initialLocation: '/login', // Qual rota abre primeiro?
  routes: <RouteBase>[

    GoRoute(
      path: '/login',
      builder: (context,state) => const LoginPage(),
    ),
    
    // Rota Inicial (Dashboard / Menu)
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const dashboardPage(); // Vamos criar essa tela abaixo
      },
      routes: <RouteBase>[
        // Rota Filha: /holerites
        GoRoute(
          path: 'holerites',
          builder: (BuildContext context, GoRouterState state) {
            return ListaPagamentos();
          },
        ),
        // Rota Filha: /calculadora
        GoRoute(
          path: 'calculadora',
          builder: (BuildContext context, GoRouterState state) {
            return const CalculadoraIMC();
          },
        ),
      ],
    ),
  ],
);
