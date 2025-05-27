
extension StringExtensions on String {
  bool containsIgnoreCase(String text) {
    return toLowerCase().contains(text.toLowerCase());
  }
}

List<String> replaceDuplicate(List<List<String>> list) {
  // 1. Map each inner list to a concatenated string
  List<String> newList = list.map((innerList) {
    return innerList.join(''); // In Dart, join() with an empty string concatenates
  }).toList(); // Convert the Iterable from map to a List

  // 2. Get distinct elements (remove duplicates)
  // Converting to a Set and back to a List is a common way to get distinct elements
  newList = newList.toSet().toList();

  // 3. Sort the list
  newList.sort(); // Sorts in place, lexicographically by default

  return newList;
}

List<List<T>> permutations<T>(List<T> list) {
  if (list.isEmpty) {
    return [[]]; // Return a list containing one empty list
  }

  List<List<T>> result = [];

  for (int i = 0; i < list.length; i++) {
    // 1. Create a sublist without the current element
    List<T> remainingElements = List<T>.from(list); // Create a mutable copy
    T currentElement = remainingElements.removeAt(i);

    // 2. Recursively get permutations of the remaining elements
    List<List<T>> permsOfRest = permutations(remainingElements);

    // 3. For each permutation of the rest, add the current element to its end
    for (List<T> p in permsOfRest) {
      result.add([...p, currentElement]); // Create a new list with currentElement appended
    }
  }
  return result;
}