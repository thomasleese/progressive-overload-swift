import Foundation
import Testing

@testable import ProgressiveOverload

struct ExampleSet: Codable, Equatable {
  var reps: Int
  var weight: Double

  var volume: Double { Double(reps) * weight }
}

typealias ExampleProgression = [ExampleSet]

struct Example: Codable {
  var weightIncrement: Double
  var maximumNumberOfReps: Int
  var progression: [ExampleProgression]

  enum CodingKeys: String, CodingKey {
    case weightIncrement = "weight-increment"
    case maximumNumberOfReps = "maximum-reps"
    case progression
  }
}

func loadExamples() -> [Example] {
  let decoder = JSONDecoder()

  let fileManager = FileManager.default

  let paths = try! fileManager.contentsOfDirectory(
    atPath: (#filePath as NSString).deletingLastPathComponent)

  var examples: [Example] = []

  for path in paths {
    if path.hasSuffix(".json") {
      let json = try! Data(contentsOf: URL(fileURLWithPath: path))
      let example = try! decoder.decode(Example.self, from: json)
      examples.append(example)
    }
  }

  return examples
}

@Test func examples() throws {
  for example in loadExamples() {
    var minimumVolume = example.progression[0].map(\.volume).reduce(0, +)
    let minimumWeight = example.progression[0].map(\.weight).min()!

    let progressiveOverload = ProgressiveOverload(
      minimumWeight: minimumWeight, minimumVolume: minimumVolume,
      maximumNumberOfReps: example.maximumNumberOfReps, weightIncrement: example.weightIncrement)

    for exampleSets in example.progression[1...] {
      let calculatedSets = progressiveOverload.suggest(numberOfSets: exampleSets.count)

      let calculatedSetsAsExampleSets = calculatedSets.map {
        ExampleSet(reps: $0.reps, weight: $0.weight)
      }

      #expect(exampleSets == calculatedSetsAsExampleSets)

      minimumVolume = exampleSets.map(\.volume).reduce(0, +)
    }
  }
}
