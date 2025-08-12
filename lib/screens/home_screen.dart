import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/images/images_bloc.dart';
import '../blocs/images/images_event.dart';
import '../blocs/images/images_state.dart';
import '../repositories/picsum_repository.dart';
import '../widgets/image_cell.dart';
import '../blocs/auth/auth_bloc.dart';
import '../blocs/auth/auth_event.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _logout(BuildContext context) {
    context.read<AuthBloc>().add(AuthLogoutRequested());
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ImagesBloc(PicsumRepository())..add(FetchImages()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Picsum Gallery'),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: 'Logout',
              onPressed: () => _logout(context),
            ),
          ],
        ),
        body: BlocBuilder<ImagesBloc, ImagesState>(
          builder: (context, state) {
            if (state is ImagesLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ImagesLoaded) {
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: state.images.length,
                itemBuilder: (context, index) {
                  return ImageCell(data: state.images[index]);
                },
              );
            } else if (state is ImagesError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
