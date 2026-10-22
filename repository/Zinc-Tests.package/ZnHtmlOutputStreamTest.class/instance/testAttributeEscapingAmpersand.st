tests
testAttributeEscapingAmpersand
	| result |
	result := ZnHtmlOutputStream streamContents: [ :html |
		html tag: #a attributes: #(href 'x?a=1&b=2') with: 'Foo' ].
	self assert: result equals: '<a href="x?a=1&amp;b=2">Foo</a>'