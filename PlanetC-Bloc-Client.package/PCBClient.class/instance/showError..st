private
showError: aString
	self show: aString.
	noticeIsError := true.
	self notifyChanged