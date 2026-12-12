testing
testGetPng

	| bytes |
	bytes := ByteArray streamContents: [ :stream |
		         PNGReadWriter putForm: (Form extent: 4 @ 4 depth: 8) onStream: stream ].
	self withServerDo: [ :server |
		| result |
		server onRequestRespond: [ :request |
			ZnResponse ok: (ZnEntity with: bytes type: ZnMimeType imagePng) ].
		result := ZnEasy getPng: server localUrl.
		self assert: result isForm.
		self assert: result extent equals: 4 @ 4 ]
