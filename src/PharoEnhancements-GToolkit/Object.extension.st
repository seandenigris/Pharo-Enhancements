Extension { #name : 'Object' }

{ #category : '*PharoEnhancements-GToolkit' }
Object class >> gtSpotterItemsFromString: aString [
	^ { self fromString: aString }
]

{ #category : '*PharoEnhancements-GToolkit' }
Object class >> peGtSpotterNewInstanceFor: aSearch [
	^ aSearch explicit
		title: 'New ' , self name;
		priority: 50;
		itemName: [ :result | '+ ', result gtDisplayText ];
		search: [ :aContext | { self fromString: aContext searchQuery trimmed } ]
]
