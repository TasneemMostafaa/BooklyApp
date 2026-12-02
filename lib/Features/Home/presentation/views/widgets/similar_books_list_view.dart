import 'package:bookly/Features/Home/presentation/view_model/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/featured_list_view_item.dart';
import 'package:bookly/core/widgets/custom_error_widget.dart';
import 'package:bookly/core/widgets/custom_loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimilarBooksListView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilarBooksCubit, SimilarBooksState>(
      builder: (context, state) {
        if(state is SimilarBooksSuccess){
          return SizedBox(
          height: MediaQuery.of(context).size.height * .15,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(5.0),
                child: FeaturedListViewItem(
                  imageUrl: 'http://books.google.com/books/content?id=K-1j2_zwhnEC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api',
                ),
              );
            },
          ),
        );
        }

        else if(state is SimilarBooksFailure){
          return CustomErrorWidget(errMsg: state.errorMessage);
        }

        else{
          return const CustomLoadingIndicator();
        }
      },
    );
  }
}
