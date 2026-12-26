Extension { #name : 'GtPharoSnippetCoder' }

{ #category : '*PharoEnhancements-GToolkit' }
GtPharoSnippetCoder >> pasteObjectMenuAddOnsAst: anAst to: coderAddOns from: aCoderViewModel [
	<gtCoderContextMenuAddOns>
	
	| node |

	GtObjectClipboard default hasLastObject ifFalse: [ ^ self ].

	node := self nodeFrom: aCoderViewModel.
	node ifNil: [ ^ self ].
	node isVariable ifFalse: [ ^ self ].

	(coderAddOns
		addContextMenuItem: 'Paste/Bind Object'
		group: BrMenuItemGroupConfiguration editing
		action: [ :viewModel |
			self
				evaluate: node variableName asString, ' := GtObjectClipboard default lastObject'
				inContext: viewModel evaluationContext
				thenDo: [ :result | self notifyEvaluatedWithResult: result ] ]
		id: #'context-menu--paste-object') priority: 1001
]
