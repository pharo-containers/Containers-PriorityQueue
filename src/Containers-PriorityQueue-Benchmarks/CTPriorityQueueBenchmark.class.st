Class {
	#name : 'CTPriorityQueueBenchmark',
	#superclass : 'Object',
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'as yet unclassified' }
CTPriorityQueueBenchmark >> runExtractionStressTest [
    "Isolates and measures the cost of O(log N) extraction"
    | benchmarker result randomizer q size data |
    size := 1000000.
    q := CTPriorityQueue new: size.
    
    randomizer := Random new seed: 42.
    data := (1 to: size) collect: [ :i | randomizer nextInteger: 10000000 ].
    
    data do: [ :each | q add: each ].
    
    benchmarker := CTPriorityQueueBenchmarker new.
    
    benchmarker blockToExecute: [
        [ q isNotEmpty ] whileTrue: [ q removeFirst ]
    ].
    
    result := benchmarker benchmark.
    ^ result
]

{ #category : 'benchmarking' }
CTPriorityQueueBenchmark >> runInsertionStressTest [
    | benchmarker result randomizer q size data |
    size := 1000000.
    q := CTPriorityQueue new: size.
    
    randomizer := Random new seed: 42.
    data := (1 to: size) collect: [ :i | randomizer nextInteger: 10000000 ].
    
    benchmarker := CTPriorityQueueBenchmarker new.
    
    benchmarker blockToExecute: [
        data do: [ :each | q add: each ]
    ].
    
    result := benchmarker benchmark.
    
    ^ result
]

{ #category : 'as yet unclassified' }
CTPriorityQueueBenchmark >> runMixedWorkloadBenchmark [
    "Simulates an algorithm loop: Extracting 1 node, but discovering 2 new ones"
    | benchmarker result randomizer q size |
    size := 500000.
    q := CTPriorityQueue new: size.
    randomizer := Random new seed: 42.
    
    "Pre-fill with a baseline of elements"
    1 to: 100000 do: [ :i | q add: (randomizer nextInteger: 1000000) ].
    
    benchmarker := CTPriorityQueueBenchmarker new.
    
    benchmarker blockToExecute: [
        size timesRepeat: [ 
            q removeFirst.
            q add: (randomizer nextInteger: 1000000).
            q add: (randomizer nextInteger: 1000000).
        ]
    ].
    
    result := benchmarker benchmark.
    ^ result
]

{ #category : 'as yet unclassified' }
CTPriorityQueueBenchmark >> runWorstCaseInsertionBenchmark [
    "Forces maximum bubbleUp: traversals by inserting in descending order"
    | benchmarker result q size |
    size := 1000000.
    q := CTPriorityQueue new: size.
    
    benchmarker := CTPriorityQueueBenchmarker new.
    
    benchmarker blockToExecute: [
        size to: 1 by: -1 do: [ :i | q add: i ]
    ].
    
    result := benchmarker benchmark.
    ^ result
]
