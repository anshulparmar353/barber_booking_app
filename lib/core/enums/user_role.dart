
enum UserRole {
  customer,
  barber,
}

UserRole userRoleFromString(String role) {
  switch (role) {
    case 'barber':
      return UserRole.barber;

    default:
      return UserRole.customer;
  }
}