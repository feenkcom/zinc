testing
testRunsTheTestOfThePath
	| response |
	response := ZnTestRunnerDelegate new
			handleRequest: (ZnRequest get: '/sunit/ZnUrlTest/testIsSlash').
	self assert: response isSuccess.
	self assert: (response contents includesSubstring: '1 ran')