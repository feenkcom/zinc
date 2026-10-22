tests
testAttributeEscapingCharacterReferenceLookalike
	| result |
	"An attribute value is text mixed with character references. A raw value that looks like a reference (here &amp;) would be decoded by a parser, which changes the value, so the ampersand must be escaped."
	result := ZnHtmlOutputStream streamContents: [ :html |
		html tag: #span attributes: #(title 'Fish &amp; Chips') with: 'Foo' ].
	self assert: result equals: '<span title="Fish &amp;amp; Chips">Foo</span>'