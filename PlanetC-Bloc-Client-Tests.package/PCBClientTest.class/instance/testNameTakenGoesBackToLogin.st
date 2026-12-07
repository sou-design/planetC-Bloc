tests
testNameTakenGoesBackToLogin
	client handle: (self message: 'rejected' with: { 'reason' -> 'name-taken' }).
	self assert: client isLoggingIn.
	self assert: client noticeIsError.
	self assert: connection isStopped