public with sharing class MySimpleClass {
    public static String getGreeting(Boolean isMorning, Boolean isAfternoon) {
        if (isMorning) {
            return 'Good morning!';
        } else if (isAfternoon) {
            return 'Good afternoon';
        } else {
            return 'Good night';
        }
    }

    public static List<User> findUsersByUsername(String username) {
        if (!Schema.sObjectType.User.isAccessible()) {
            throw new SecurityException('Insufficient access to query User records.');
        }
        return [SELECT Id, Name, Username FROM User WHERE Username = :username LIMIT 100];
    }
}