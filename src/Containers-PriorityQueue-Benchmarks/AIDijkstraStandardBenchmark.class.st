Class {
	#name : 'AIDijkstraStandardBenchmark',
	#superclass : 'AIDijkstraAbstractBenchmark',
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'running' }
AIDijkstraStandardBenchmark >> setUp [
    dijkstra := AIDijkstra new.
    super setUp.
]
