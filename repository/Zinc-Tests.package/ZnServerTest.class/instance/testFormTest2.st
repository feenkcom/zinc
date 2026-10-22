tests
testFormTest2
	| inputs attributeValues emValues client |
	inputs := #( '1+2=3 & 2+1=3' 'single ''' 'double " - cool ?' 'élèves français' 'Ελλάδα' ).
	"The page shows each input twice, as an attribute value and as a text.
	The expected HTML of both is written literally and corresponds to the inputs by position."
	attributeValues := #( '1+2=3 &amp; 2+1=3' 'single ''' 'double &quot; - cool ?' 'élèves français' 'Ελλάδα' ).
	emValues := #( '1+2=3 &amp; 2+1=3' 'single ''' 'double " - cool ?' 'élèves français' 'Ελλάδα' ).
	self assert: attributeValues size = inputs size.
	self assert: emValues size = inputs size.
	self withServerDo: [ :server |
		(client := ZnClient new)
			url: server localUrl;
			addPathSegment: 'form-test-2'.
		inputs withIndexDo: [ :each :index |
			client
				formAt: 'input' put: each;
				post.
			self assert: client isSuccess.
			self assert: (client contents includesSubstring: 'value="' , (attributeValues at: index) , '"').
			self assert: (client contents includesSubstring: '<em>' , (emValues at: index) , '</em>') ] ]