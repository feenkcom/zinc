tests
testAttributeEscapingGreaterThan
	| result |
	result := ZnHtmlOutputStream streamContents: [ :html |
		html tag: #span attributes: #(title 'a > b') with: 'Foo' ].
	self assert: result equals: '<span title="a &gt; b">Foo</span>'