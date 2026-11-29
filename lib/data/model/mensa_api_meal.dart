import 'mensa_api_allergens_decoded.dart';

/// Raw meal entry as returned by the external REST API.
class MensaApiMeal {
  /// Unique numeric identifier assigned by the backend database.
  final int id;

  /// Display title of the dish (typically in German).
  final String title;

  /// Serving date in ISO-8601 `YYYY-MM-DD` format.
  final String date;

  /// Localized serving date formatted for German display (e.g., `'27.11.2026'`).
  final String dateGerman;

  /// Menu line or counter category (e.g., `'Hauptgericht'`, `'Beilage'`).
  final String category;

  /// Identifier slug of the dining hall where this meal is served.
  final String venue;

  /// Human-readable name of the dining hall where this meal is served.
  final String venueName;

  /// Formatted price string for students (e.g., `'2,90 €'`).
  final String priceStudents;

  /// Formatted price string for university staff.
  final String priceStaff;

  /// Formatted price string for external guests.
  final String priceGuests;

  /// Comma-separated raw allergen and additive codes (e.g., `'A1,G,2'`).
  final String allergensRaw;

  /// Structured breakdown of allergens and additives, or `null` if none apply
  /// or if the backend omits the object.
  final MensaApiAllergensDecoded? allergensDecoded;

  /// Unstructured or HTML-formatted nutritional information string, if provided.
  final String nutrition;

  /// Label or metadata for an optional action button provided by the CMS.
  final String button;

  /// Full-resolution JPEG image URL, or an empty string if unavailable.
  final String imageJpeg;

  /// Full-resolution WebP image URL, or an empty string if unavailable.
  final String imageWebp;

  /// Medium/small JPEG image URL, or an empty string if unavailable.
  final String imageJpegSmall;

  /// Medium/small WebP image URL, or an empty string if unavailable.
  final String imageWebpSmall;

  /// Thumbnail JPEG image URL, or an empty string if unavailable.
  final String imageJpegThumb;

  /// Thumbnail WebP image URL, or an empty string if unavailable.
  final String imageWebpThumb;

  const MensaApiMeal({
    required this.id,
    required this.title,
    required this.date,
    required this.dateGerman,
    required this.category,
    required this.venue,
    required this.venueName,
    required this.priceStudents,
    required this.priceStaff,
    required this.priceGuests,
    required this.allergensRaw,
    this.allergensDecoded,
    required this.nutrition,
    required this.button,
    required this.imageJpeg,
    required this.imageWebp,
    required this.imageJpegSmall,
    required this.imageWebpSmall,
    required this.imageJpegThumb,
    required this.imageWebpThumb,
  });

  MensaApiMeal copyWith({
    int? id,
    String? title,
    String? date,
    String? dateGerman,
    String? category,
    String? venue,
    String? venueName,
    String? priceStudents,
    String? priceStaff,
    String? priceGuests,
    String? allergensRaw,
    MensaApiAllergensDecoded? allergensDecoded,
    String? nutrition,
    String? button,
    String? imageJpeg,
    String? imageWebp,
    String? imageJpegSmall,
    String? imageWebpSmall,
    String? imageJpegThumb,
    String? imageWebpThumb,
  }) {
    return MensaApiMeal(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      dateGerman: dateGerman ?? this.dateGerman,
      category: category ?? this.category,
      venue: venue ?? this.venue,
      venueName: venueName ?? this.venueName,
      priceStudents: priceStudents ?? this.priceStudents,
      priceStaff: priceStaff ?? this.priceStaff,
      priceGuests: priceGuests ?? this.priceGuests,
      allergensRaw: allergensRaw ?? this.allergensRaw,
      allergensDecoded: allergensDecoded ?? this.allergensDecoded,
      nutrition: nutrition ?? this.nutrition,
      button: button ?? this.button,
      imageJpeg: imageJpeg ?? this.imageJpeg,
      imageWebp: imageWebp ?? this.imageWebp,
      imageJpegSmall: imageJpegSmall ?? this.imageJpegSmall,
      imageWebpSmall: imageWebpSmall ?? this.imageWebpSmall,
      imageJpegThumb: imageJpegThumb ?? this.imageJpegThumb,
      imageWebpThumb: imageWebpThumb ?? this.imageWebpThumb,
    );
  }

  factory MensaApiMeal.fromJson(Map<String, dynamic> json) {
    final rawDecoded = json['allergens_decoded'];

    return MensaApiMeal(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      dateGerman: json['date_german']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      venue: json['venue']?.toString() ?? '',
      venueName: json['venue_name']?.toString() ?? '',
      priceStudents: json['price_students']?.toString() ?? '',
      priceStaff: json['price_staff']?.toString() ?? '',
      priceGuests: json['price_guests']?.toString() ?? '',
      allergensRaw: json['allergens_raw']?.toString() ?? '',
      allergensDecoded: rawDecoded is Map<String, dynamic>
          ? MensaApiAllergensDecoded.fromJson(rawDecoded)
          : null,
      nutrition: json['nutrition']?.toString() ?? '',
      button: json['button']?.toString() ?? '',
      imageJpeg: json['image_jpeg']?.toString() ?? '',
      imageWebp: json['image_webp']?.toString() ?? '',
      imageJpegSmall: json['image_jpeg_small']?.toString() ?? '',
      imageWebpSmall: json['image_webp_small']?.toString() ?? '',
      imageJpegThumb: json['image_jpeg_thumb']?.toString() ?? '',
      imageWebpThumb: json['image_webp_thumb']?.toString() ?? '',
    );
  }
}
