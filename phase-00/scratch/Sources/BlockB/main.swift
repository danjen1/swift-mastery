// Block B — Control Flow, Functions, Closures, Enumerations
// Chapters: Control Flow · Functions · Closures · Enumerations (+ Error Handling intro if linked)
// Quiz: ../../quizzes/quiz-b-control-functions-enums.md
// Build after: projects/phase-00/project-00a-enum-cli
// Run:  swift run block-b

// MARK: - Scratch
print("--- Block B scratch ---")

// MARK: - Control Flow
// Try: for-in, while, switch with where, early exit with guard

let base = 3
let power = 10
var answer = 1
for _ in 1...power {
  answer *= base
}
print("\(base) to the power of \(power) is \(answer)")  // ignored index variable

let minutes = 60
let minuteInterval = 5
for _ in stride(from: 0, to: minutes, by: minuteInterval) {
  // render the tick mark every 5 minutes (0, 5, 10, 15 ... 45, 50, 55)
}

let hours = 12
let hourInterval = 3
for _ in stride(from: 3, through: hours, by: hourInterval) {
  // render the tick mark every 3 hours (3, 6, 9, 12)
}

let finalSquare = 25
var board = [Int](repeating: 0, count: finalSquare + 1)
board[03] = +08
board[06] = +11
board[09] = +09
board[10] = +02
board[14] = -10
board[19] = -11
board[22] = -02
board[24] = -08

var square = 0
// var diceRoll = 0
while square < finalSquare {  // roll the dice
  square += Int.random(in: 1...6)
  if square < board.count {  // if we're still on the board, move up or down for a snake or a ladder
    square += board[square]
  }
}
print("Game over!")

square = 0
repeat {
  // move up or down for a snake or ladder
  square += board[square]
  // roll the dice
  // move by the rolled amount
  square += Int.random(in: 1...6)
} while square < finalSquare
print("Game over!")

let temperatureInCelsius = 25
let weatherAdvice =
  if temperatureInCelsius <= 0 {  // if expression
    "It's very cold. Consider wearing a scarf."
  } else if temperatureInCelsius >= 30 {
    "It's really warm. Don't forget to wear sunscreen."
  } else {
    "It's not that cold. Wear a T-shirt."
  }

print(weatherAdvice)

let anotherCharacter: Character = "a"
let message =
  switch anotherCharacter {  // switch expression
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
let naturalCount =
  switch approximateCount {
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
case (0, 0):
  print("\(somePoint) is at the origin")
case (_, 0):
  print("\(somePoint) is on the x-axis")
case (0, _):
  print("\(somePoint) is on the y-axis")
case (-2...2, -2...2):
  print("\(somePoint) is inside the box")
default:
  print("\(somePoint) is outside of the box")
}

let anotherPoint = (2, 0)
switch anotherPoint {
case (let x, 0):
  print("on the x-axis with an x value of \(x)")
case (0, let y):
  print("on the y-axis with a y value of \(y)")
case (let x, let y):
  print("somewhere else at (\(x), \(y))")
}

let yetAnotherPoint = (1, -1)
switch yetAnotherPoint {
case (let x, let y) where x == y:
  print("(\(x), \(y)) is on the line x == y")
case (let x, let y) where x == -y:
  print("(\(x), \(y)) is on the line x == -y")
case (let x, let y):
  print("(\(x), \(y)) is just some arbitrary point")
}

// MARK: - Functions
// Try: argument labels, default params, returning tuples, inout

func greet(person: String) -> String {
  let greeting = "Hello, " + person + "!"
  return greeting
}

func minMax(array: [Int]) -> (min: Int, max: Int) {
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

let bounds = minMax(array: [8, -6, 2, 109, 3, 71])
print("min is \(bounds.min) and max is \(bounds.max)")

// MARK: - Closures
// Try: trailing closure, shorthand $0, capturing a local var




// MARK: - Enumerations
// Try: raw values, associated values, switch exhaustiveness
