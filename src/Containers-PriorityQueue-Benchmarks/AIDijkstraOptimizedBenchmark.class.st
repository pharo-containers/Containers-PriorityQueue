Class {
	#name : 'AIDijkstraOptimizedBenchmark',
	#superclass : 'AIDijkstraAbstractBenchmark',
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'running' }
AIDijkstraOptimizedBenchmark >> setUp [
    dijkstra := AIDijkstra new.
    super setUp.
]
