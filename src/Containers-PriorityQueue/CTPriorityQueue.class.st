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

{ #category : 'accessing' }
CTPriorityQueue >> elements [
    ^ elements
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

{ #category : 'accessing' }
CTPriorityQueue >> size [
    ^ elements size
]

{ #category : 'accessing' }
CTPriorityQueue >> sortBlock: aBlock [
    sortBlock := aBlock
]
