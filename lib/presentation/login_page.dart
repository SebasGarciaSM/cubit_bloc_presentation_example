import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:cubit_bloc_presentation_example/data/auth_repository.dart';
import 'package:cubit_bloc_presentation_example/presentation/home/home_page.dart';
import 'package:cubit_bloc_presentation_example/presentation/login_cubit.dart';
import 'package:cubit_bloc_presentation_example/presentation/login_presentation_event.dart';
import 'package:cubit_bloc_presentation_example/presentation/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(
        AuthRepository(),
      ),
      child: BlocPresentationListener<LoginCubit, LoginPresentationEvent>(
        listener: (context, event) {
          switch (event) {
            case ShowErrorMessage():
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(event.message)),
              );
            case NavigateToHome():
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
              );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Login'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: BlocBuilder<LoginCubit, LoginState>(
              builder: (context, state) {
                return Column(
                  children: [
                    TextField(
                      onChanged: context.read<LoginCubit>().emailChanged,
                      decoration: const InputDecoration(labelText: 'Email'),
                    ),
                    TextField(
                      onChanged: context.read<LoginCubit>().passwordChanged,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Password'),
                    ),
                    const SizedBox(
                      height: 24,
                    ),

                    if (state.status == LoginStatus.loading)
                      const CircularProgressIndicator()
                    else
                      ElevatedButton(
                        onPressed: () => context.read<LoginCubit>().login(),
                        child: const Text('Login'),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
