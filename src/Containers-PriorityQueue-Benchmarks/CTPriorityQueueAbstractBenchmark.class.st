Class {
	#name : 'CTPriorityQueueAbstractBenchmark',
	#superclass : 'Object',
	#instVars : [
		'queue',
		'size',
		'data',
		'random'
	],
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'running' }
CTPriorityQueueAbstractBenchmark >> setUp [
    size := 1000000.
    random := Random new seed: 42.
    queue := CTPriorityQueue new: size.
]
