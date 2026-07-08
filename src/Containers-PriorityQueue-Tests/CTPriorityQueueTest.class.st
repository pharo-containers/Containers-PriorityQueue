Class {
	#name : 'CTPriorityQueueTest',
	#superclass : 'TestCase',
	#instVars : [
		'queue'
	],
	#category : 'Containers-PriorityQueue-Tests',
	#package : 'Containers-PriorityQueue-Tests'
}

{ #category : 'running' }
CTPriorityQueueTest >> setUp [
    super setUp.
    queue := CTPriorityQueue new
]

{ #category : 'tests' }
CTPriorityQueueTest >> testAddAll [
    | result |
    result := queue addAll: #(15 5 10).
    
    self assert: queue size equals: 3.
    self assert: queue removeFirst equals: 5.
    self assert: result identicalTo: queue.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testAddAndRemoveFirst [
    queue := CTPriorityQueue new.
    
    queue add: 10; add: 5; add: 15; add: 2.
    
    self assert: queue removeFirst equals: 2.
    self assert: queue removeFirst equals: 5.
    self assert: queue removeFirst equals: 10.
    self assert: queue removeFirst equals: 15.
    
    self assert: queue isEmpty.

]

{ #category : 'tests' }
CTPriorityQueueTest >> testAddSingleElement [
    queue add: 42.
    self assert: queue size equals: 1.
    self deny: queue isEmpty.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testCreationWithCapacity [
    | pq |
    pq := CTPriorityQueue new: 20.
    self assert: pq size equals: 0.
    self assert: pq isEmpty.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testCreationWithInvalidCapacity [
    self should: [ CTPriorityQueue new: -5 ] raise: Error.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testDefaultCreation [
    self assert: queue size equals: 0.
    self assert: queue isEmpty.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testDuplicateValues [
    queue add: 5; add: 10; add: 5; add: 2; add: 10.
    
    self assert: queue removeFirst equals: 2.
    self assert: queue removeFirst equals: 5.
    self assert: queue removeFirst equals: 5.
    self assert: queue removeFirst equals: 10.
    self assert: queue removeFirst equals: 10.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testDynamicCapacityGrowth [
    queue := CTPriorityQueue new: 3.
    
    queue add: 10; add: 9; add: 8.
    queue add: 7; add: 6.
    
    self assert: queue size equals: 5.
    self assert: queue removeFirst equals: 6.
    self assert: queue removeFirst equals: 7.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testErrorOnEmptyFirst [
    self should: [ queue first ] raise: Error.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testErrorOnEmptyRemoveFirst [
    self should: [ queue removeFirst ] raise: Error.
    
    queue add: 1.
    queue removeFirst.
    self should: [ queue removeFirst ] raise: Error.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testFirstOnEmptyRaisesError [
    queue := CTPriorityQueue new.
    self should: [ queue first ] raise: Error.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testFirstWithoutRemoving [
    queue add: 10; add: 5.
    
    self assert: queue first equals: 5.
    self assert: queue size equals: 2.
    self assert: queue first equals: 5.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testIncludes [
    queue addAll: #(10 20 30).
    
    self assert: (queue includes: 20).
    self deny: (queue includes: 99).
]

{ #category : 'tests' }
CTPriorityQueueTest >> testInterleavedAddAndRemove [
    queue add: 10; add: 5.
    self assert: queue removeFirst equals: 5.
    
    queue add: 2; add: 8.
    self assert: queue removeFirst equals: 2.
    self assert: queue removeFirst equals: 8.
    self assert: queue removeFirst equals: 10.
    self assert: queue isEmpty.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testIsEmpty [
    queue := CTPriorityQueue new.
    self assert: queue isEmpty.
    
    queue add: 5.
    self deny: queue isEmpty.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testLargeCollectionSorting [
    | size random elements extracted |
    size := 1000.
    random := Random new seed: 42.
    elements := (1 to: size) collect: [ :i | random nextInteger: 5000 ].
    
    elements do: [ :e | queue add: e ].
    self assert: queue size equals: size.
    
    extracted := OrderedCollection new: size.
    [ queue isNotEmpty ] whileTrue: [ extracted add: queue removeFirst ].
    
    self assert: extracted asArray equals: elements sorted asArray.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testMinHeapOrdering [
    queue add: 10; add: 5; add: 15; add: 2.
    
    self assert: queue removeFirst equals: 2.
    self assert: queue removeFirst equals: 5.
    self assert: queue removeFirst equals: 10.
    self assert: queue removeFirst equals: 15.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testRemoveAll [
    queue add: 5; add: 10; add: 15.
    queue removeAll.
    
    self assert: queue isEmpty.
    self assert: queue size equals: 0.
    
    queue add: 42.
    self assert: queue first equals: 42.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testRemoveFirstOnEmptyRaisesError [
    queue := CTPriorityQueue new.
    self should: [ queue removeFirst ] raise: Error. 
]

{ #category : 'tests' }
CTPriorityQueueTest >> testRemoveFirstSingleElement [
    | element |
    queue add: 99.
    element := queue removeFirst.
    
    self assert: element equals: 99.
    self assert: queue isEmpty.
    self assert: queue size equals: 0.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testReverseInsertion [
    queue add: 5; add: 4; add: 3; add: 2; add: 1.
    
    self assert: queue removeFirst equals: 1.
    self assert: queue removeFirst equals: 2.
    self assert: queue removeFirst equals: 3.
    self assert: queue removeFirst equals: 4.
    self assert: queue removeFirst equals: 5.
]

{ #category : 'tests' }
CTPriorityQueueTest >> testSize [
    queue := CTPriorityQueue new.
    self assert: queue size equals: 0.
    
    queue add: 10.
    queue add: 20.
    self assert: queue size equals: 2.
    
    queue removeFirst.
    self assert: queue size equals: 1.
]
