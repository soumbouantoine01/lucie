import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucie/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:lucie/features/auth/presentation/bloc/auth_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc,AuthState>(
      listener: (context, state) {
        if(state is AuthErrorState){
          ScaffoldMessenger(
            child:SnackBar(content: Text(state.message)) ,
            );
        }
      },
      builder: (context, state) {
        if(state is AuthAuthenticatedState){
          return Scaffold(
            body: Center(
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundImage: context
                    .read()
                    .authRepository
                    .getCurrentUser()!
                    .photoUrl!,
                  ),
                  Text(state.userId),
                ],
              ),
            ),
          );
        }

        if (state is AuthCheckConnectionState) {
          return Scaffold(
            body: Center(
              child: Column(
                children: [
                  
                ],
              ),
            ),
          );
        }

        return Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}