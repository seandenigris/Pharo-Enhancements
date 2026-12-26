Extension { #name : 'LePageType' }

{ #category : '*PharoEnhancements-GToolkit' }
LePageType >> asContentUIModel [
	^ LePageViewModel new pageModel: self page
]

{ #category : '*PharoEnhancements-GToolkit' }
LePageType >> pageElementClass [
	^ PeLePageElement
]

{ #category : '*PharoEnhancements-GToolkit' }
LePageType >> snippetBuilder [
	^ LeParentSnippetBuilder new
		parent: self page;
		database: self page database.
]

{ #category : '*PharoEnhancements-GToolkit' }
LePageType class >> updatePageTypes [
	"Send from the class-side initialize method of a new page type.
    Existing databases may predate the new type, as may the cached
    JSON reader and writer mappings."

    LeDatabase allSubInstancesDo: #populatePageTypes.
    LeJsonV4 cleanUp
]
