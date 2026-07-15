Class {
	#name : 'CTVMProfilerRunner',
	#superclass : 'Object',
	#instVars : [
		'benchmarkClass'
	],
	#category : 'Containers-PriorityQueue-Benchmarks',
	#package : 'Containers-PriorityQueue-Benchmarks'
}

{ #category : 'accessing' }
CTVMProfilerRunner >> benchmarkClass: aClass [
    benchmarkClass := aClass
]

{ #category : 'accessing' }
CTVMProfilerRunner >> run [
    | instance benchmarker result jsonString stream |
    instance := benchmarkClass new.
    instance setUp.
    
    benchmarker := CTPriorityQueueBenchmarker new.
    benchmarker blockToExecute: [ instance run ].
    result := benchmarker benchmark.
    
    "Build the JSON payload"
    jsonString := '{',
        '"benchmark":"', benchmarkClass name, '",',
        '"executionTime_us":', result executionTime asString, ',',
        '"allocatedBytes":0,',
        '"gcTime_ms":', ((result fullGCTime + result incrementalGCTime) // 1000) asString,
        '}'.
        
    "Append to the JSON file safely"
    stream := 'rebench-metrics.json' asFileReference writeStream.
    stream setToEnd.
    stream nextPutAll: jsonString; cr.
    stream close.
    ^ result 
]
