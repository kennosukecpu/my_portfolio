int countOver50(List<int> nums) {
  int count = 0;
  for (final n in nums) {
    if (n > 50) {
      count++;
    }
  }
  return count;
}

List<String> namesOver30(Map<String, int> members) {
  List<String> names = [];
  for (final m in members.entries) {
    if (members[m.key] > 30) {
      names.add(m.key);
    }
  }
  return names;
}

bool contains(List<int> nums, int target) {
  for (final n in nums) {
    if (n == target) {
      return true;
    }
  }
  return false;
}
