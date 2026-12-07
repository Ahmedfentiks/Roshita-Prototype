/// A patient ID is a GUID of 36 characters. Lists and headers show its first
/// 8, which is enough to tell patients apart; the full one is what the copy
/// buttons give.
String shortId(String id) => id.length > 8 ? id.substring(0, 8) : id;
