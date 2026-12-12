private
jpegReadWriter

	^ (JPEGReadWriter respondsTo:
		 #putForm:quality:progressiveJPEG:onFileNamed:)
		ifTrue: [ JPEGReadWriter ]
		ifFalse: [ Smalltalk globals at: #PluginBasedJPEGReadWriter ]