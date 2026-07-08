Class {
	#name : 'CTPriorityQueue',
	#superclass : 'Object',
	#instVars : [
		'elements',
		'sortBlock'
	],
	#category : 'Containers-PriorityQueue',
	#package : 'Containers-PriorityQueue'
}

{ #category : 'instance creation' }
CTPriorityQueue class >> new: anInteger [
    ^ self basicNew initialize: anInteger
]

{ #category : 'add/remove' }
CTPriorityQueue >> add: anElement [
    elements addLast: anElement.
    self bubbleUp: elements size.
    ^ anElement
]

{ #category : 'add/remove' }
CTPriorityQueue >> addAll: aCollection [
    "Add all elements of the given collection to the priority queue."
    aCollection do: [ :each | self add: each ].
    ^ self
]

{ #category : 'private' }
CTPriorityQueue >> bubbleUp: initialIndex [
    | currentIndex parentIndex |
    currentIndex := initialIndex.
    
    [ currentIndex > 1 ] whileTrue: [
        parentIndex := currentIndex // 2.
        (sortBlock value: (elements at: currentIndex) value: (elements at: parentIndex))
            ifTrue: [
                elements swap: currentIndex with: parentIndex.
                currentIndex := parentIndex
            ]
            ifFalse: [ ^ self ]
    ]
]

{ #category : 'accessing' }
CTPriorityQueue >> elements [
    ^ elements
]

{ #category : 'accessing' }
CTPriorityQueue >> first [
    self isEmpty ifTrue: [ self error: 'Priority queue is empty' ].
    ^ elements first
]

{ #category : 'accessing' }
CTPriorityQueue >> includes: anObject [
    "Delegate the search to the underlying collection."
    ^ elements includes: anObject
]

{ #category : 'initialization' }
CTPriorityQueue >> initialize [
    super initialize.
    elements := OrderedCollection new.
    sortBlock := [ :a :b | a < b ]. "min heap by default"
]

{ #category : 'initialization' }
CTPriorityQueue >> initialize: anInteger [
    super initialize.
    elements := OrderedCollection new: anInteger.
    sortBlock := [ :a :b | a < b ].
]

{ #category : 'accessing' }
CTPriorityQueue >> isEmpty [
    ^ elements isEmpty
]

{ #category : 'accessing' }
CTPriorityQueue >> isNotEmpty [
    ^ self isEmpty not
]

{ #category : 'add/remove' }
CTPriorityQueue >> removeAll [
    "Remove all elements from the priority queue."
    elements removeAll
]

{ #category : 'add/remove' }
CTPriorityQueue >> removeFirst [
    | firstElement |
    self isEmpty ifTrue: [ self error: 'Priority queue is empty' ].
    
    firstElement := elements first.
    elements size = 1 ifTrue: [ 
        elements removeLast.
        ^ firstElement 
    ].
    
    elements at: 1 put: elements removeLast.
    self sinkDown: 1.
    
    ^ firstElement
]

{ #category : 'private' }
CTPriorityQueue >> sinkDown: initialIndex [
    | currentIndex left right target queueSize |
    currentIndex := initialIndex.
    queueSize := elements size.
    
    [ true ] whileTrue: [
        left := currentIndex * 2.
        right := left + 1.
        target := currentIndex.
        
        (left <= queueSize and: [ sortBlock value: (elements at: left) value: (elements at: target) ])
            ifTrue: [ target := left ].
            
        (right <= queueSize and: [ sortBlock value: (elements at: right) value: (elements at: target) ])
            ifTrue: [ target := right ].
            
        target = currentIndex 
            ifTrue: [ ^ self ]
            ifFalse: [
                elements swap: currentIndex with: target.
                currentIndex := target
            ]
    ]
]

{ #category : 'accessing' }
CTPriorityQueue >> size [
    ^ elements size
]

{ #category : 'accessing' }
CTPriorityQueue >> sortBlock: aBlock [
    sortBlock := aBlock
]
