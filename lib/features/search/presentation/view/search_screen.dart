import 'package:books_app_yudin/features/search/presentation/bloc/search_bloc.dart';
import 'package:books_app_yudin/features/search/presentation/bloc/search_event.dart';
import 'package:books_app_yudin/features/search/presentation/bloc/search_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search for a book...',
              prefixIcon: Icon(Icons.search, color: theme.iconTheme.color),
              filled: true,
              fillColor:
                  theme.inputDecorationTheme.fillColor ??
                  theme.colorScheme.surface.withValues(alpha: 0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: theme.dividerColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: theme.dividerColor),
              ),
            ),
            onChanged: (value) {
              context.read<SearchBloc>().add(SearchQueryChanged(query: value));
            },
          ),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.centerLeft,
            child: Text("Results", style: TextStyle(fontSize: 24)),
          ),

          const SizedBox(height: 10),

          BlocBuilder<SearchBloc, SearchState>(
            builder: (context, state) {
              if (state.status == SearchStatus.loading) {
                return CircularProgressIndicator();
              }
              if (state.status == SearchStatus.failure) {
                return Text('No results...');
              }
              return Expanded(
                child: ListView.separated(
                  itemCount: state.results.length,
                  separatorBuilder: (context, index) =>
                      Divider(color: theme.dividerColor),
                  itemBuilder: (context, index) {
                    return Text(
                      state.results[index].title,
                      style: theme.textTheme.bodyLarge,
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
