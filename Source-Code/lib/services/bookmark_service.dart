import 'package:flutter/foundation.dart';

import '../models/service_category.dart';

class BookmarkService {
  BookmarkService._();

  static final ValueNotifier<Set<String>> bookmarkedIds =
      ValueNotifier<Set<String>>(<String>{
    'edu_scholarship',
    'cert_income',
  });

  static bool isBookmarked(String serviceId) =>
      bookmarkedIds.value.contains(serviceId);

  static bool toggle(String serviceId) {
    final next = Set<String>.of(bookmarkedIds.value);
    final bool added;
    if (next.contains(serviceId)) {
      next.remove(serviceId);
      added = false;
    } else {
      next.add(serviceId);
      added = true;
    }
    bookmarkedIds.value = next;
    return added;
  }

  static void reset({Set<String>? initial}) {
    bookmarkedIds.value = Set<String>.of(initial ?? <String>{});
  }

  static List<GovServiceSearchResult> getBookmarkedServices() {
    final ids = bookmarkedIds.value;
    final results = <GovServiceSearchResult>[];
    for (final category in kGovServiceCategories) {
      for (final service in category.services) {
        if (ids.contains(service.id)) {
          results.add(
            GovServiceSearchResult(
              category: category,
              service: service,
            ),
          );
        }
      }
    }
    return results;
  }
}
