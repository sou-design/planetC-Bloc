I am a results table with the look of the tables of PCBGameElement: a header row,
bold family rows separated by a line, lighter member rows.

Example:
	(PCBTableElement headers: #( 'FAMILY' 'ROUND 1' ))
		addFamilyRow: #( 'alice' 5 );
		addMemberRow: #( '   H1' 2 );
		yourself