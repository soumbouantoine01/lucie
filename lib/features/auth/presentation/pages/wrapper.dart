import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucie/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:lucie/features/auth/presentation/bloc/auth_event.dart';
import 'package:lucie/features/auth/presentation/bloc/auth_state.dart';

class Wrapper extends StatefulWidget {
  const Wrapper({super.key});

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
       
      },
      builder: (context, state) {
        if (state is AuthLoadingState) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));

        }
        if (state is AuthAuthenticatedState) {
          context.push("/homePage");
        }
         if (state is AuthUnauthenticatedState) {
          context.push("/loginWithGoogle");
        }
         return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(onPressed: (){
                context.read<AuthBloc>().add(AuthSignOutEvent());
              }, icon: const Icon(Icons.logout))
            ],
          ),
          body: Center(child: TextButton(
          onPressed: (){
            context.push("/signInWithGoogle");
          }, child:Text("Aller sur login"))));
        
      } ,
     
    );
  }
}
