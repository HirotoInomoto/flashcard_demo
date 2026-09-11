import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'data/genre.dart';
import 'flashcard_database.dart';
import 'models/flashcard.dart';
import 'models/genre.dart';

// ジャンルは変化しないデータなので Provider で管理する
final genreProvider = Provider<List<Genre>>((ref) => genreList);

// カードは SQLite で永続化して管理するデータなので FutureProvider で管理する
final flashcardProvider = FutureProvider<List<Flashcard>>(
  (ref) => FlashcardDatabase().getFlashcards(),
);

// ジャンルごとのカード一覧は、ジャンルの id を受け取る .family 修飾子を用いて管理する
final flashcardsByGenreProvider =
    FutureProvider.family<List<Flashcard>, int>(
  (ref, genreId) => FlashcardDatabase().getFlashcardsByGenre(genreId),
);
