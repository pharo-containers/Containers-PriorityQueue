Class {
	#name : 'CTPriorityQueueBenchmarker',
	#superclass : 'Object',
	#instVars : [
		'block'
	],
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'as yet unclassified' }
CTPriorityQueueBenchmarker >> benchmark [
    | startFullGC startIncGC startTime endFullGC endIncGC endTime |
    
    startFullGC := Smalltalk vm totalFullGCTime.
    startIncGC := Smalltalk vm totalIncrementalGCTime.
    startTime := Time primUTCMicrosecondsClock.

    block value.
    
    endTime := Time primUTCMicrosecondsClock - startTime.
    "Multiply by 1000 to convert millisecond GC time into microseconds"
    endFullGC := (Smalltalk vm totalFullGCTime - startFullGC) * 1000.
    endIncGC := (Smalltalk vm totalIncrementalGCTime - startIncGC) * 1000.

    ^ CTPriorityQueueBenchmarkerResult new
          executionTime: endTime;
          fullGCTime: endFullGC;
          incrementalGCTime: endIncGC;
          yourself
]

{ #category : 'as yet unclassified' }
CTPriorityQueueBenchmarker >> blockToExecute: aBlock [
    block := aBlock
]
