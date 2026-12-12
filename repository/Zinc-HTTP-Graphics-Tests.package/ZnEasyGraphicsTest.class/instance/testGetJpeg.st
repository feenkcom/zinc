testing
testGetJpeg

	| bytes |
	bytes := ByteArray streamContents: [ :stream |
		         self jpegReadWriter putForm: (Form extent: 4 @ 4 depth: 8) onStream: stream ].
	self withServerDo: [ :server |
		| result |
		server onRequestRespond: [ :request |
			ZnResponse ok: (ZnEntity with: bytes type: ZnMimeType imageJpeg) ].
		result := ZnEasy getJpeg: server localUrl.
		self assert: result isForm.
		self assert: result extent equals: 4 @ 4 ]
