testing
testGetGif

	| bytes |
	bytes := ByteArray streamContents: [ :stream |
		         GIFReadWriter putForm: (Form extent: 4 @ 4 depth: 8) onStream: stream ].
	self withServerDo: [ :server |
		| result |
		server onRequestRespond: [ :request |
			ZnResponse ok: (ZnEntity with: bytes type: ZnMimeType imageGif) ].
		result := ZnEasy getGif: server localUrl.
		self assert: result isForm.
		self assert: result extent equals: 4 @ 4 ]
