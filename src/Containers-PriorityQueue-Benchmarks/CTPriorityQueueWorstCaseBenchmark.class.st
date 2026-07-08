Class {
	#name : 'CTPriorityQueueWorstCaseBenchmark',
	#superclass : 'CTPriorityQueueAbstractBenchmark',
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'running' }
CTPriorityQueueWorstCaseBenchmark >> run [
    size to: 1 by: -1 do: [ :i | queue add: i ].

]
