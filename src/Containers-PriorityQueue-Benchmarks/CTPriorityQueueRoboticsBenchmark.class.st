Class {
	#name : 'CTPriorityQueueRoboticsBenchmark',
	#superclass : 'CTPriorityQueueAbstractBenchmark',
	#instVars : [
		'tasksProcessed'
	],
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'running' }
CTPriorityQueueRoboticsBenchmark >> run [
    [ tasksProcessed < size ] whileTrue: [ 
        | sensorReading |
        
        queue isNotEmpty ifTrue: [ 
            queue removeFirst.
            tasksProcessed := tasksProcessed + 1.
        ].
        
        sensorReading := random nextInteger: 100.
        
        sensorReading > 95 ifTrue: [ 
            queue add: (1 -> 'EMERGENCY BRAKE - OBSTACLE DETECTED').
        ] 
        ifFalse: [ 
            sensorReading > 80 ifTrue: [ 
                queue add: (8 -> 'Update LIDAR telemetry map').
            ]
        ].
    ]
]

{ #category : 'running' }
CTPriorityQueueRoboticsBenchmark >> setUp [
    super setUp.
    size := 500000.
    tasksProcessed := 0.
    
    queue sortBlock: [ :a :b | a key <= b key ].
    
    1 to: 100000 do: [ :i | 
        queue add: (5 -> ('Navigate to waypoint {1}' format: {i})).
    ].
]
