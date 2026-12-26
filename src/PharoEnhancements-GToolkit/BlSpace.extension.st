Extension { #name : 'BlSpace' }

{ #category : '*PharoEnhancements-GToolkit' }
BlSpace >> peGtPharoSourceCoderTreeInitializeNode: aNodeElement [
	(aNodeElement childNamed: #label) text: self title.
	(aNodeElement childNamed: #bind) visibility: BlVisibility hidden
]
