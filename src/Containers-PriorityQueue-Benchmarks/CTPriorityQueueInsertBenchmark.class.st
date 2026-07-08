Class {
	#name : 'CTPriorityQueueInsertBenchmark',
	#superclass : 'CTPriorityQueueAbstractBenchmark',
	#instVars : [
		'elementsToInsert'
	],
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'running' }
CTPriorityQueueInsertBenchmark >> run [
    elementsToInsert do: [ :each | queue add: each ].
]

{ #category : 'running' }
CTPriorityQueueInsertBenchmark >> setUp [
    super setUp.
    elementsToInsert := (1 to: size) collect: [ :i | random nextInteger: 10000000 ].

]
