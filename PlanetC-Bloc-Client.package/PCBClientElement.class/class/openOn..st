instance creation
openOn: aUrlString
	^ self openClient: (PCBClient url: aUrlString)