turns
resetSelections
	placement := Array new: placement size.
	protectedSelection removeAll.
	self refreshHarvesters.
	self refreshProtection