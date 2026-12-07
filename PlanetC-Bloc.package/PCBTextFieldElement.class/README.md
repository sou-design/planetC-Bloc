I am a one-line text field made only of Bloc elements, in the style of PCBButtonElement.

Click me to give me the focus, type, Backspace erases, Enter evaluates the accept block.

Example:
	(PCBTextFieldElement new)
		placeholder: 'e.g. alice';
		whenAcceptedDo: [ :aString | aString traceCr ];
		yourself