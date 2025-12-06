//
//  Calculator.swift
//  ProgressiveOverload
//
//  Created by Thomas Leese on 07/09/2025.
//

import Algorithms

struct ProgressiveOverload {
  let minimumWeight: Double
  let minimumVolume: Double
  let maximumNumberOfReps: Int
  let weightIncrement: Double

  typealias SuggestedSet = (reps: Int, weight: Double)

  func suggest(numberOfSets: Int, increments: Int = 1) -> [SuggestedSet] {
    let targetVolume = minimumVolume + (weightIncrement * Double(increments))

    let minimumVolumes = divideEvenly(
      targetVolume,
      numberOfSets,
      withIncrement: weightIncrement
    )

    return calculateSuggestedSets(
      minimumWeight: minimumWeight,
      minimumVolumes: minimumVolumes,
      maximumNumberOfReps: maximumNumberOfReps,
      weightIncrement: weightIncrement
    )
  }

  private func addOrSubtract<T: Numeric>(_ value: T, to target: inout T, forwards: Bool) {
    if forwards {
      target += value
    } else {
      target -= value
    }
  }

  private func applyRemainder(
    _ remainder: Double, to numbers: [Double], withStep step: Double, forwards: Bool
  ) -> [Double] {
    var numbers = numbers
    var remainder = remainder

    let indexes: [Int] = forwards ? Array(numbers.indices) : numbers.indices.reversed()
    var cycle = indexes.cycled().makeIterator()

    var index = cycle.next()!
    while remainder > step {
      addOrSubtract(step, to: &numbers[index], forwards: forwards)
      remainder -= step
      index = cycle.next()!
    }

    addOrSubtract(remainder, to: &numbers[index], forwards: forwards)

    return numbers
  }

  private func addRemainder(
    _ remainder: Double, to numbers: [Double], withIncrement increment: Double
  ) -> [Double] {
    applyRemainder(remainder, to: numbers, withStep: increment, forwards: true)
  }

  private func subtractRemainder(
    _ remainder: Double, to numbers: [Double], withDecrement decrement: Double
  ) -> [Double] {
    applyRemainder(remainder, to: numbers, withStep: decrement, forwards: false)
  }

  private func divideEvenly(_ value: Double, _ count: Int, withIncrement increment: Double)
    -> [Double]
  {
    let numberValue = (value / Double(count)).rounded(.down)
    let numbers = Array(repeating: numberValue, count: count)
    let remainder = value - (numberValue * Double(count))
    return addRemainder(remainder, to: numbers, withIncrement: increment)
  }

  private func calculateSuggestedSet(
    minimumWeight: Double, minimumVolume: Double, maximumNumberOfReps: Int, weightIncrement: Double
  ) -> SuggestedSet {
    var weight = minimumWeight
    var reps = Int((minimumVolume / weight).rounded(.up))

    while reps > maximumNumberOfReps {
      weight += weightIncrement
      reps = Int((minimumVolume / weight).rounded(.up))
    }

    return SuggestedSet(reps: reps, weight: weight)
  }

  private func calculateSuggestedSets(
    minimumWeight: Double, minimumVolumes: [Double], maximumNumberOfReps: Int,
    weightIncrement: Double
  ) -> [SuggestedSet] {
    var minimumVolumes = minimumVolumes
    var newSets: [SuggestedSet] = []

    for i in 0..<minimumVolumes.count {
      let newSet = calculateSuggestedSet(
        minimumWeight: minimumWeight,
        minimumVolume: minimumVolumes[i],
        maximumNumberOfReps: maximumNumberOfReps,
        weightIncrement: weightIncrement
      )

      newSets.append(newSet)

      let remainder = Double(newSet.reps) * newSet.weight - minimumVolumes[i]

      if !minimumVolumes[(i + 1)...].isEmpty {
        let replacementMinVolumes = self.subtractRemainder(
          remainder, to: Array(minimumVolumes[(i + 1)...]), withDecrement: weightIncrement
        )
        minimumVolumes.replaceSubrange((i + 1)..., with: replacementMinVolumes)
      }
    }

    return newSets
  }
}
