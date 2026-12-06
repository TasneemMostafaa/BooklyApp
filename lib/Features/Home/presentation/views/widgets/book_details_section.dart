import 'package:bookly/Features/Home/data/models/book_model/book_model.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/book_rating.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/books_action.dart';
import 'package:bookly/Features/Home/presentation/views/widgets/featured_list_view_item.dart';
import 'package:bookly/core/utils/styles.dart';
import 'package:flutter/material.dart';

class BookDetailsSection extends StatelessWidget {
  const new({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * .22),
          child: FeaturedListViewItem(imageUrl: bookModel.volumeInfo.imageLinks?.thumbnail??'',),
        ),
        const SizedBox(height: 25),
        Text(bookModel.volumeInfo.title??'', style: Styles.titleStyle20, textAlign: TextAlign.center,),
        const SizedBox(height: 4),
        Opacity(
          opacity: .7,
          child: Text(
            bookModel.volumeInfo.authors?[0]??'',
            style: Styles.titleStyle16.copyWith(
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 8),
        const BookRating(rating: 5, count: 1 ,mainAxisAlignment: MainAxisAlignment.center),
        const SizedBox(height: 30),
        BooksAction(bookModel: bookModel,),
      ],
    );
  }
}
