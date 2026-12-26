Extension { #name : 'BrTabModel' }

{ #category : '*PharoEnhancements-GToolkit' }
BrTabModel >> peGtPharoSourceCoderTreeInitializeNode: aNodeElement [
	(aNodeElement childNamed: #label) text: self model title.
	(aNodeElement childNamed: #bind) visibility: BlVisibility hidden
]
