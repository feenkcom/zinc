testing
testUnknownTestCaseClass
	| response |
	response := ZnTestRunnerDelegate new
			handleRequest: (ZnRequest get: '/sunit/NoSuchTestCaseClass').
	self assert: response code equals: 404.
	self assert: (response contents includesSubstring: 'No such class')