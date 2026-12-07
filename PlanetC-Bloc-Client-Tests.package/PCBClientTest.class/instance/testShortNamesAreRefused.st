tests
testShortNamesAreRefused
	| fresh |
	fresh := PCBClient new.
	fresh join: 'al'.
	self assert: fresh isLoggingIn.
	self assert: fresh noticeIsError.
	self assert: fresh connection isNil