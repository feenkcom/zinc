html
escapeAttributeValue: string
	"Write string, escaping characters as needed for the value of an attribute that is enclosed in double quotes.
	Ampersand and less-than are escaped as in a regular text (see #escapeCharacter:), and so are greater-than and double quote.
	This follows the 'escaping a string' algorithm of the HTML standard (serializing HTML fragments) in the attribute mode,
	except for the non-breaking space."

	string do: [ :each |
		each == $"
			ifTrue: [ stream nextPutAll: '&quot;' ]
			ifFalse: [
				each == $>
					ifTrue: [ stream nextPutAll: '&gt;' ]
					ifFalse: [ self escapeCharacter: each ] ] ]