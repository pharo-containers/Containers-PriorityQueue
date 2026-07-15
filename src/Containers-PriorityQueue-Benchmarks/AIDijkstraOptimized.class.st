Class {
	#name : 'AIDijkstraOptimized',
	#superclass : 'AIDijkstra',
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'running' }
AIDijkstraOptimized >> run [
    | pq |
    pq := CTPriorityQueue new.
    pq sortBlock: [ :nodeA :nodeB | nodeA priority <= nodeB priority ].
    
    start priority: 0.
    pq add: start.

    [ pq isNotEmpty ] whileTrue: [ 
        | node minWeight |
        node := self removeMostPromisingPair: pq.
        minWeight := node priority.
        node visited: true.

        "Lazy Deletion"
        node pathDistance < minWeight ifFalse: [ 
            node outgoingEdges do: [ :edge | 
                edge to visited ifFalse: [ 
                    | newDistance |
                    newDistance := node pathDistance + edge weight.
                    
                    newDistance < edge to pathDistance ifTrue: [ 
                        self updateDistance: newDistance of: edge to previousNode: node.
                        edge to priority: newDistance.
                        pq add: edge to ] ] ] ] ]
]
