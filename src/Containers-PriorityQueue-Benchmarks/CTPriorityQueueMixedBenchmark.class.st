Class {
	#name : 'CTPriorityQueueMixedBenchmark',
	#superclass : 'CTPriorityQueueAbstractBenchmark',
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'running' }
CTPriorityQueueMixedBenchmark >> run [
    size timesRepeat: [
        queue removeFirst.
        queue add: (random nextInteger: 1000000).
        queue add: (random nextInteger: 1000000).
    ].
]

{ #category : 'running' }
CTPriorityQueueMixedBenchmark >> setUp [
    super setUp.
    size := 500000.
    1 to: 100000 do: [ :i | queue add: (random nextInteger: 1000000) ].

]
