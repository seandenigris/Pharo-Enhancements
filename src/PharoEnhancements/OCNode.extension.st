Extension { #name : 'OCNode' }

{ #category : '*PharoEnhancements' }
OCNode >> peTransformer [
	^ PeASTTransformer on: self
]
