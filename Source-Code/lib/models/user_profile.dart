class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.applicantId,
    required this.dateOfBirth,
    required this.district,
    required this.address,
    required this.category,
  });

  final String fullName;
  final String email;
  final String phone;
  final String applicantId;
  final String dateOfBirth;
  final String district;
  final String address;
  final String category;

  String get initials {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) {
      return 'F';
    }
    if (parts.length == 1) {
      return parts.first[0].toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  UserProfile copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? applicantId,
    String? dateOfBirth,
    String? district,
    String? address,
    String? category,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      applicantId: applicantId ?? this.applicantId,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      district: district ?? this.district,
      address: address ?? this.address,
      category: category ?? this.category,
    );
  }
}

const List<String> kProfileCategories = [
  'Student',
  'General Citizen',
  'Job Seeker',
  'Senior Citizen',
];

const UserProfile kDefaultUserProfile = UserProfile(
  fullName: 'Ilamathi S',
  email: 'ilamathi@example.edu',
  phone: '9876543210',
  applicantId: 'FEE-2026-0418',
  dateOfBirth: '14 May 2006',
  district: 'Coimbatore',
  address: '42 Bharathi Nagar, Peelamedu, Coimbatore',
  category: 'Student',
);

bool isValidProfileEmail(String value) {
  final trimmed = value.trim();
  return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmed);
}

bool isValidProfilePhone(String value) {
  final digits = value.replaceAll(RegExp(r'\D'), '');
  return digits.length == 10;
}
