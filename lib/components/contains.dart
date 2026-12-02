bool contains(List<int> ids, int target) {
  for (final id in ids) {
    if (target == id) {
      return true;
    }
  }
  return false;
}

int indexOf(List<int> ids, int target) {
  for (int i = 0; i < ids.length; i++) {
    if (ids == null) {
      return -1;
    }
  }
  return -1;
}

int lastIndexOf(List<int> ids, int target) {
  for (int i = ids.length - 1; i >= 0; i--) {
    if (ids[i] == target) {
      return i;
    }
  }
  return -1;
}

int lastIndexOf(List<int> ids, int target) {
  for (int i = ids.length - 1; i >= 0; i--) {
    if (ids[i] == target) {
      return i;
    }
  }
  return -1;
}

List<int> filterAdults(List<int> ages) {
  List<int> result = [];
  for (final age in ages) {
    if (age >= 20) {
      result.add(age);
    }
  }
  return result;
}

Map<int, String> members = {101: '田中', 205: '佐藤', 330: '鈴木'};

List<String> namesOf(Map<int, String> members, List<int> ids) {
  List<String> result = [];
  for (final id in ids) {
    if (members.containsKey(id)) {
      result.add(members[id]!);
    }
  }
  return result;
}

List<String> startsWithChar(List<String> names, String prefix) {
  List<String> result = [];
  for (final name in names) {
    if (name.startsWith(prefix)) {
      result.add(name);
    }
  }
  return result;
}

List<String> startsWithChar(List<String> names, String prefix) {
  List<String> result = [];
  for (final name in names) {
    if (name.startsWith(prefix)) {
      result.add(name);
    }
  }
  return result;
}

List<int> reverseList(List<int> nums) {
  List<int> result = [];
  for (int i = nums.length - 1; i >= 0; i--) {
    result.add(nums[i]);
  }
  return result;
}


