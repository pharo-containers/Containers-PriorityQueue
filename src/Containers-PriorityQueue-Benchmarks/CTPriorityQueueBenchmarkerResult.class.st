Class {
	#name : 'CTPriorityQueueBenchmarkerResult',
	#superclass : 'Object',
	#instVars : [
		'executionTime',
		'fullGCTime',
		'incrementalGCTime'
	],
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'accessing' }
CTPriorityQueueBenchmarkerResult >> executionTime [
    ^ executionTime
]

{ #category : 'accessing' }
CTPriorityQueueBenchmarkerResult >> executionTime: anInteger [
    executionTime := anInteger
]

{ #category : 'accessing' }
CTPriorityQueueBenchmarkerResult >> fullGCTime [
    ^ fullGCTime
]

{ #category : 'accessing' }
CTPriorityQueueBenchmarkerResult >> fullGCTime: anInteger [
    fullGCTime := anInteger
]

{ #category : 'accessing' }
CTPriorityQueueBenchmarkerResult >> incrementalGCTime [
    ^ incrementalGCTime
]

{ #category : 'accessing' }
CTPriorityQueueBenchmarkerResult >> incrementalGCTime: anInteger [
    incrementalGCTime := anInteger
]

{ #category : 'accessing' }
CTPriorityQueueBenchmarkerResult >> relativeGCTime [
    "Prevent ZeroDivide if the code executes in under 1 microsecond"
    executionTime = 0 ifTrue: [ ^ '0.00 %' ].
    ^ (((fullGCTime + incrementalGCTime) / executionTime * 100) asFloat
           printShowingDecimalPlaces: 2) , ' %'
]
