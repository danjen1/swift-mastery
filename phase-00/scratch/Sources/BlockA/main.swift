// Block A — Basics, Operators, Strings, Collections
// Chapters: The Basics · Basic Operators · Strings and Characters · Collection Types
// Quiz: ../../quizzes/quiz-a-basics.md
// Run:  swift run block-a

print("--- Block A scratch ---")

// MARK: - The Basics
// Try: let vs var, type in

var currentLoginAttempt = 0
var environment = "development"
let maximumNumberOfLoginAttempts: Int

if environment == "development" {
  maximumNumberOfLoginAttempts = 100
} else {
  maximumNumberOfLoginAttempts = 10
}

print("Hello ", terminator: "")  // prevents linebreak
print("The current environment is \(environment)")

let http404Error = (404, "Not Found")  // tuple
let (statusCode, statusMessage) = http404Error
print("Status code is \(statusCode) & Status message is \(statusMessage)")
let (justTheStatusCode, _) = http404Error
print("The status code is \(justTheStatusCode)")
let http200Status = (statusCode: 200, description: "OK")  // named tuple elements
print("The status code is \(http200Status.statusCode)")

let possibleNumber = "123"

if let actualNumber = Int(possibleNumber) {
  print("The string \"\(possibleNumber)\" has an integer value of \(actualNumber)")
} else {
  print("The string \"\(possibleNumber)\" couldn't be converted to an integer")
}

let myNumber = Int(possibleNumber)

if let myNumber {
  print("My number is \(myNumber)")
}

let name: String? = nil
let greeting = "Hello, " + (name ?? "friend") + "!"
print(greeting)

func canThrowAnError() throws {
  // this function may or may not throw an error
}

do {
  try canThrowAnError()
  // no error was thrown
} catch {
  // an error was thrown
}

let age = 3
assert(age >= 0, "A person's age can't be less than zero.")

// MARK: - Basic Operators
// Try: arithmetic, comparison, === vs == on a tiny class, nil-coalescing

let (x, y) = (1, 2)

let contentHeight = 40
let hasHeader = true
let rowHeight = contentHeight + (hasHeader ? 50 : 20)

for index in 1...5 {
  print("\(index) times 5 is \(index * 5)")
}

let names = ["Anna", "Alex", "Brian", "Jack"]
let count = names.count
for i in 0..<count {
  print("Person \(i + 1) is called \(names[i])")
}

for name in names[2...] {
  print(name)
}

// MARK: - Strings and Characters
// Try: interpolation, counting characters vs utf8.count, substring care

let someString = "Some string literal value"
let quotation = """
  The White Rabbit put on his spectacles.  "Where shall I begin,
  please your Majesty?" he asked.

  "Begin at the beginning," the King said gravely, "and go on
  till you come to the end; then stop."
  """

let unusualMenagerie = "Koala 🐨, Snail 🐌, Penguin 🐧, Dromedary 🐪"
print("unusualMenagerie has \(unusualMenagerie.count) characters")

let greeting1 = "Guten Tag!"
var g = greeting1[greeting1.startIndex]  // G
var exc = greeting1[greeting1.index(before: greeting1.endIndex)]  // !
var u = greeting1[greeting1.index(after: greeting1.startIndex)]  // u
let index = greeting1.index(greeting1.startIndex, offsetBy: 7)
var a = greeting1[index]  // a

var welcome = "hello"
welcome.insert("!", at: welcome.endIndex)  // welcome now equals "hello!"
welcome.insert(contentsOf: " there", at: welcome.index(before: welcome.endIndex))  // welcome now equals "hello there!"

let romeoAndJuliet = [
  "Act 1 Scene 1: Verona, A public place",
  "Act 1 Scene 2: Capulet's mansion",
  "Act 1 Scene 3: A room in Capulet's mansion",
  "Act 1 Scene 4: A street outside Capulet's mansion",
  "Act 1 Scene 5: The Great Hall in Capulet's mansion",
  "Act 2 Scene 1: Outside Capulet's mansion",
  "Act 2 Scene 2: Capulet's orchard",
  "Act 2 Scene 3: Outside Friar Lawrence's cell",
  "Act 2 Scene 4: A street in Verona",
  "Act 2 Scene 5: Capulet's mansion",
  "Act 2 Scene 6: Friar Lawrence's cell",
]

var act1SceneCount = 0
for scene in romeoAndJuliet {
  if scene.hasPrefix("Act 1") {
    act1SceneCount += 1
  }
}
print("There are \(act1SceneCount) scenes in Act 1")

var mansionCount = 0
var cellCount = 0
for scene in romeoAndJuliet {
  if scene.hasSuffix("Capulet's mansion") {
    mansionCount += 1
  } else if scene.hasSuffix("Friar Lawrence's cell") {
    cellCount += 1
  }
}
print("\(mansionCount) mansion scenes; \(cellCount) cell scenes")

// MARK: - Collection Types
// Try: Array append vs copy, Dictionary optional lookup, Set membership
// Make immutable collections if contents don't need to be mutated

var someInts: [Int] = []
var threeDoubles = Array(repeating: 0.0, count: 3)  // threeDoubles is of type [Double], and equals [0.0, 0.0, 0.0]

var shoppingList: [String] = [
  "Eggs",
  "Milk",
]  // array literal [String] is optional type is inferred

for (index, value) in shoppingList.enumerated() {
  print("Item \(index + 1): \(value)")
}

var letters = Set<Character>()
print("letters is of type Set<Character> with \(letters.count) items.")

var favoriteGenres1: Set<String> = ["Rock", "Classical", "Hip hop"]
var favoriteGenres: Set = ["Rock", "Classical", "Hip hop"]  // initialize Set with an arrray literal

for genre in favoriteGenres.sorted() {
  print("\(genre)")
}

let oddDigits: Set = [1, 3, 5, 7, 9]
let evenDigits: Set = [0, 2, 4, 6, 8]
let singleDigitPrimeNumbers: Set = [2, 3, 5, 7]

print(oddDigits.union(evenDigits).sorted())  // [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
print(oddDigits.intersection(evenDigits).sorted())  // []
print(oddDigits.subtracting(singleDigitPrimeNumbers).sorted())  // [1, 9]
print(oddDigits.symmetricDifference(singleDigitPrimeNumbers).sorted())  // [1, 2, 9]

var namesOfIntegers: [Int: String] = [:]  // empty Dictionary
namesOfIntegers[16] = "sixteen"
print(namesOfIntegers.keys)

var airports: [String: String] = ["YYZ": "Toronto Pearson", "DUB": "Dublin"]  // Dictionary with Dictionary literal
var airports2: [String: String] = ["YYZ": "Toronto Pearson", "DUB": "Dublin"]  // inferred typing

var airports3 = [
  "YYZ": "Toronto Pearson",
  "DUB": "Dublin",
]  // trailing comma
airports["LHR"] = "London"

if let oldValue = airports.updateValue("Dublin Airport", forKey: "DUB") {
  print("The old value for DUB was \(oldValue).")
}

if let removedValue = airports.removeValue(forKey: "DUB") {
  print("The removed airport's name is \(removedValue).")
} else {
  print("The airports dictionary doesn't contain a value for DUB.")
}

for (airportCode, airportName) in airports.sorted(by: { $0.key < $1.key }) {
  print("\(airportCode): \(airportName)")
}  // sorted Dictionary iteration

let airportCodes = [String](airports.keys)  // airportCodes is ["LHR", "YYZ"]
let airportNames = [String](airports.values)  // airportNames is ["London Heathrow", "Toronto Pearson"]

print([1, 2, 3, 4, 5].filter { $0 % 2 == 0 })