tests
testEscapeAttributeValue
	| result |
	result := String streamContents: [ :stream |
		(ZnHtmlOutputStream on: stream) escapeAttributeValue: 'A & B < C > D "E"' ].
	self assert: result equals: 'A &amp; B &lt; C &gt; D &quot;E&quot;'