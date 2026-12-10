accessing
methodFromString: aString
	method := (ZnCurrentOptions at: #allowedMethods)
		detect: [ :each | each asString = aString ]
		ifNone: [ (ZnUnknownHttpMethod method: aString) signal ]