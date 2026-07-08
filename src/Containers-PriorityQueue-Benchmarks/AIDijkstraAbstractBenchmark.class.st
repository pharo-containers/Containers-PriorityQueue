Class {
	#name : 'AIDijkstraAbstractBenchmark',
	#superclass : 'Object',
	#instVars : [
		'dijkstra',
		'nodes'
	],
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'running' }
AIDijkstraAbstractBenchmark >> run [
    dijkstra run
]

{ #category : 'running' }
AIDijkstraAbstractBenchmark >> setUp [
    | numNodes edgesPerNode randomizer rawEdges |
    numNodes := 1000.
    edgesPerNode := 500. 
    randomizer := Random new seed: 42.
    
    nodes := (1 to: numNodes) asArray.
    
    rawEdges := OrderedCollection new.
    nodes do: [ :u |
        edgesPerNode timesRepeat: [
            | v weight |
            v := randomizer nextInteger: numNodes.
            weight := randomizer nextInteger: 1000.
            rawEdges add: { u . v . weight } ] ].
            
    "The dijkstra object is already instantiated by the subclass!"
    dijkstra nodes: nodes.
    dijkstra edges: rawEdges from: #first to: #second weight: #third.
    dijkstra start: nodes first.
]
