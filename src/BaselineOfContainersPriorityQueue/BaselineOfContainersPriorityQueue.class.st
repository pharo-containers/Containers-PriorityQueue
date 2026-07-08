Class {
	#name : 'BaselineOfContainersPriorityQueue',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfContainersPriorityQueue',
	#package : 'BaselineOfContainersPriorityQueue'
}

{ #category : 'baselines' }
BaselineOfContainersPriorityQueue >> baseline: spec [
	<baseline>

	spec for: #common do: [
		spec package: 'Containers-PriorityQueue'.
		
		spec package: 'Containers-PriorityQueue-Tests' with: [
			spec requires: #('Containers-PriorityQueue')
		].
		
		spec package: 'Containers-PriorityQueue-Benchmarks' with: [
			spec requires: #('Containers-PriorityQueue')
		].

		spec group: 'Core' with: #('Containers-PriorityQueue').
		spec group: 'Tests' with: #('Containers-PriorityQueue-Tests').
		spec group: 'Benchmarks' with: #('Containers-PriorityQueue-Benchmarks').
		spec group: 'default' with: #('Core' 'Tests' 'Benchmarks').
	]
]
