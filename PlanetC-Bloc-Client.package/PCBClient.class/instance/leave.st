connection
leave
	"Back to the login screen ('Not you? Change name')"

	self disconnect.
	view := #login.
	role := nil.
	self show: ''.
	self notifyChanged