// Block B — Control Flow, Functions, Closures, Enumerations
// Chapters: Control Flow · Functions · Closures · Enumerations (+ Error Handling intro if linked)
// Quiz: ../../quizzes/quiz-b-control-functions-enums.md
// Build after: projects/phase-00/project-00a-enum-cli
// Run:  swift run block-b

print("--- Block B scratch ---")

// MARK: - Control Flow
// Try: for-in, while, switch with where, early exit with guard

let names = ["Anna", "Alex", "Brian", "Jack"]
for name in names {
    print("Hello, \(name)")
}

let numberOfLegs = ["spider": 8, "ant": 6, "cat": 4]
for (animalName, legCount) in numberOfLegs {
    print("\(animalName)s have \(legCount) legs")
}

for index in 1...5 {
    print("\(index) times 5 is \(index * 5)")
}

let base = 3
let power = 10
var answer = 1
for _ in 1...power {
    answer *= base
}

let minutes = 60
for _ in 0..<minutes {
    // to do
}

let minuteInterval = 5
for tickMark in stride(from: 0, to: minutes, by: minuteInterval) {
    print(tickMark)
}

let hours = 12
let hoursInterval = 3
for tickMark in stride(from: 3, through: hours, by: hoursInterval) {
    print(tickMark)
}

let finalScore = 25
var board = [Int](repeating: 0, count: finalScore)
board[03] = +08; board[06] = +11; board[09] = +09; board[10] = +02
board[14] = -10; board[19] = -11; board[22] = -02; board[24] = -08

var square = 0
var diceRoll = 0

while square < finalScore {
    diceRoll = Int.random(in: 1...6)
    print("Roll: \(diceRoll)")
    square += diceRoll
    print("Square + diceRoll \(square)")
    if square < board.count {
        square += board[square]
        print("Square + board[square] \(square)")
    }
}

square = 0

repeat {
    square += board[square]
    diceRoll = Int.random(in: 1...6)
    square += diceRoll
} while square < finalScore


let temperatureInCelsius = 25
let weatherAdvice: String

if temperatureInCelsius <= 0 {
    weatherAdvice = "It's very cold. Consider wearing a scarf."
} else if temperatureInCelsius >= 30 {
    weatherAdvice = "It's really warm. Don't forget to wear sunscreen."
} else {
    weatherAdvice = "It's not that cold. Wear a T-shirt."
}

print(weatherAdvice)

let weatherAdviceTwo = if temperatureInCelsius <= 0 {
    "It's very cold. Consider wearing a scarf."
} else if temperatureInCelsius >= 30 {
    "It's really warm. Don't forget to wear sunscreen."
} else {
    "It's not that cold. Wear a T-shirt."
}

print(weatherAdviceTwo)

let freezeWarning: String? = if temperatureInCelsius <= 0 {
    "Its below freezing"
} else {
    nil
}
print(freezeWarning ?? "nil")

enum TemperatureError: Error {
    case boiling(message: String)
}

let weatherAdviceThree = if temperatureInCelsius > 100 {
    throw TemperatureError.boiling(message: "It's too hot, it's boiling")
} else {
    "It's a reasonable temperature."
}

let someCharacter: Character = "z"
switch someCharacter {
case "a":
    print("The first letter of hte Latin alphabet")
case "z":
    print("The last letter of the Latin alphabet")
default:
    print("Some other character")
}

let anotherCharacter: Character = "a"
let message = switch anotherCharacter {
case "a":
    "The first letter of the Latin alphabet"
case "z":
    "The last letter of the Latin alphabet"
default:
    "Some other character"
}

print(message)


let approximateCount = 62
let countedThings = "moons orbiting Saturn"
let naturalCount = switch approximateCount {
case 0:
    "no"
case 1..<5:
    "a few"
case 5..<12:
    "several"
case 12..<100:
    "dozens of"
case 100..<1000:
    "hundreds of"
default:
    "many"
}
print("There are \(naturalCount) \(countedThings).")


let somePoint = (1, 1)
switch somePoint {
//case (0, 0):
//    print("\(somePoint) is at the origin")
//case (_, 0):
//    print("\(somePoint) is on the x-axis")
//case (0, _):
//    print("\(somePoint) is on the y-axis")
case (-2...2, -2...2):
    print("\(somePoint) is inside the box")
default:
    print("\(somePoint) is outside of the box")
}


//let anotherPoint = (2, 0)
//switch anotherPoint {
//case (let x, 0):
//    print("on the x-axis with an x value of \(x)")
//case (0, let y):
//    print("on the y-axis with a y value of \(y)")
//case let (x, y):
//    print("somewhere else at (\(x), \(y))")
//}

//let yetAnotherPoint = (1, -1)
//switch yetAnotherPoint {
//case let (x, y) where x == y:
//    print("(\(x), \(y)) is on the line x == y")
//case let (x, y) where x == -y:
//    print("(\(x), \(y)) is on the line x == -y")
//case let (x, y):
//    print("(\(x), \(y)) is just some arbitrary point")
//}


let someCharacterTwo: Character = "e"
let messageTwo = switch someCharacterTwo {
case "a", "e", "i", "o", "u":
    "is a vowel"
case "b", "c", "d", "f", "g", "h", "j", "k", "l", "m",
    "n", "p", "q", "r", "s", "t", "v", "w", "x", "y", "z":
    "is a consonant"
default:
    "isn't a vowel or a consonant"
}

print("\(someCharacterTwo) \(messageTwo)")

//let stillAnotherPoint = (9, 0)
//switch stillAnotherPoint {
//case (let distance, 0), (0, let distance):
//    print("On an axis, \(distance) from the origin")
//default:
//    print("Not on an axis")
//}

let somePointThree = (12, 100)
if case (let x, 100) = somePointThree {
    print("Found a point on the y=100 line, at \(x)")
}

let points = [(10, 0), (30, -30), (-20, 0)]

for (x, y) in points {
    if y == 0 {
        print("Found a point on the x-axis at \(x)")
    }
}
for case (let x, _) in points {
    print("Found a point on the x-axis at \(x)")
}

for case let (x, y) in points where x == y || x == -y  {
    print("Found (\(x), \(y)) along a line through the origin")
}


let puzzleInput = "great minds think alike"
var puzzleOutput = ""
let charactersToRemove: [Character] = ["a", "e", "i", "o", "u", " "]
for character in puzzleInput {
    if charactersToRemove.contains(character) {
        continue
    }
    puzzleOutput.append(character)
}
print(puzzleOutput)

let numberSymbol: Character = "三"  // Chinese symbol for the number 3
var possibleIntegerValue: Int?
switch numberSymbol {
case "1", "١", "一", "๑":
    possibleIntegerValue = 1
case "2", "٢", "二", "๒":
    possibleIntegerValue = 2
case "3", "٣", "三", "๓":
    possibleIntegerValue = 3
case "4", "٤", "四", "๔":
    possibleIntegerValue = 4
default:
    break
}
if let integerValue = possibleIntegerValue {
    print("The integer value of \(numberSymbol) is \(integerValue).")
} else {
    print("An integer value couldn't be found for \(numberSymbol).")
}


let integerToDescribe = 5
var description = "The number \(integerToDescribe) is"
switch integerToDescribe {
case 2, 3, 5, 7, 11, 13, 17, 19:
    description += " a prime number, and also"
    fallthrough
default:
    description += " an integer."
}
print(description)


let finalSquareTwo = 25
var boardTwo = [Int](repeating: 0, count: finalSquareTwo + 1)
board[03] = +08; board[06] = +11; board[09] = +09; board[10] = +02
board[14] = -10; board[19] = -11; board[22] = -02; board[24] = -08
var squareTwo = 0
var diceRollTwo = 0

gameLoop: while square != finalSquareTwo {
    diceRollTwo = Int.random(in: 1...6)
    switch squareTwo + diceRollTwo {
    case finalSquareTwo:
        // diceRoll will move us to the final square, so the game is over
        break gameLoop
    case let newSquare where newSquare > finalSquareTwo:
        // diceRoll will move us beyond the final square, so roll again
        continue gameLoop
    default:
        // this is a valid move, so find out its effect
        squareTwo += diceRollTwo
        squareTwo += boardTwo[squareTwo]
    }
}
print("Game over!")

func greet(person: [String: String]) {
    guard let name = person["name"] else {
        return
    }


    print("Hello \(name)!")


    guard let location = person["location"] else {
        print("I hope the weather is nice near you.")
        return
    }


    print("I hope the weather is nice in \(location).")
}


greet(person: ["name": "John"])
// Prints "Hello John!"
// Prints "I hope the weather is nice near you."
greet(person: ["name": "Jane", "location": "Cupertino"])
// Prints "Hello Jane!"
// Prints "I hope the weather is nice in Cupertino."


var scoreThree = 1
if scoreThree < 10 {
    defer {
        print(scoreThree)
    }
    scoreThree += 5
}

var scoreFour = 3
if scoreFour < 100 {
    scoreFour += 100
    defer {
        scoreFour -= 100
    }
    // Other code that uses the score with its bonus goes here.
    print(scoreFour)
}
// Prints "103".

if scoreFour < 10 {
    defer {
        print(scoreFour)
    }
    defer {
        print("The score is:")
    }
    scoreFour += 5
}
// Prints "The score is:".
// Prints "6".


// MARK: - Functions
// Try: argument labels, default params, returning tuples, inout

func greet(person: String) -> String {
    return "Hello, " + person + "!"
}

func greetAgain(person: String) -> String {
    return "Hello again, " + person + "!"
}
print(greetAgain(person: "Anna"))

print(greet(person: "Anna"))

func alreadyGreeted(person: String, alreadyGreeted: Bool) -> String {
    return alreadyGreeted ? greet(person: person) : greet(person: person)
}
print(alreadyGreeted(person: "Tim", alreadyGreeted: true))

func printAndCount(string: String) -> Int {
    print(string)
    return string.count
}
func printWithoutCounting(string: String) {
    let _ = printAndCount(string: string)
}
//printAndCount(string: "hello, world")
// prints "hello, world" and returns a value of 12
printWithoutCounting(string: "hello, world")
// prints "hello, world" but doesn't return a value

func minMax(array: [Int]) -> (min: Int, max: Int)? {
    if array.isEmpty { return nil }
    var currentMin = array[0]
    var currentMax = array[0]
    
    for value in array[1..<array.count] {
        if value < currentMin {
            currentMin = value
        } else if value > currentMax {
            currentMax = value
        }
    }
    return (currentMin, currentMax)
}

if let bounds = minMax(array: [8, -6, 2, 109, 3, 71]) {
    print("min is \(bounds.min) and max is \(bounds.max)")
}

func homeGreet(person: String, from hometown: String) -> String {
    "Hello \(person)! Glad you could visit from \(hometown)"
}

print(homeGreet(person: "Bill", from: "Cupertino"))

func arithmeticMean(_ numbers: Double...) -> Double {
    var total: Double = 0
    for number in numbers {
        total += number
    }
    return total / Double(numbers.count)
}

func addTwoInts(a: Int, b: Int) -> Int {
    return a + b
}

func multiplyTwoInts(a: Int, b: Int) -> Int {
    return a * b
}

func swapTwoInts(_ a: inout Int, _ b: inout Int) {
    let temporaryA = a
    a = b
    b = temporaryA
}

var someInt = 3
var anotherInt = 107
swapTwoInts(&someInt, &anotherInt)
print("someing is now \(someInt) and anotherInt is now \(anotherInt)")

var mathFunction: (Int, Int) -> Int = addTwoInts
print("Result of mathFunction assigned to addTwoInts: \(mathFunction(2, 3))")

mathFunction = multiplyTwoInts
print("Result of mathFunction assigned to multiplyTwoInts: \(mathFunction(2, 3))")

func printMathResult(_ mathFunction: (Int, Int) -> Int, _ a: Int, _ b: Int) {
    print("Result: \(mathFunction(a, b))")
}
printMathResult(addTwoInts, 3, 5)
//
//func stepForward(_ input: Int) -> Int {
//    return input + 1
//}
//func stepBackward(_ input: Int) -> Int {
//    return input - 1
//}
//
//func chooseStepFunction(backward: Bool) -> (Int) -> Int {
//    return backward ? stepBackward : stepForward
//}


// MARK: - Closures
// Try: trailing closure, shorthand $0, capturing a local var

let namesTwo = ["Chris", "Alex", "Ewa", "Barry", "Daniella"]
func backwardTwo(_ s1: String, _ s2: String) -> Bool {
    return s1 > s2
}
var reversedNames = names.sorted(by: backwardTwo)

reversedNames = names.sorted(by: { $0 > $1 } )
reversedNames = names.sorted(by: >)
reversedNames = names.sorted { $0 > $1 }

let digitNames = [
    0: "Zero", 1: "One", 2: "Two",   3: "Three", 4: "Four",
    5: "Five", 6: "Six", 7: "Seven", 8: "Eight", 9: "Nine"
]
let numbers = [16, 58, 510]



// MARK: - Enumerations
// Try: raw values, associated values, switch exhaustiveness
