Class {
	#name : 'CTPriorityQueueExtractBenchmark',
	#superclass : 'CTPriorityQueueAbstractBenchmark',
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'running' }
CTPriorityQueueExtractBenchmark >> run [
    [ queue isNotEmpty ] whileTrue: [ queue removeFirst ].
]

{ #category : 'running' }
CTPriorityQueueExtractBenchmark >> setUp [
    super setUp.
    1 to: size do: [ :i | queue add: (random nextInteger: 10000000) ].

]
