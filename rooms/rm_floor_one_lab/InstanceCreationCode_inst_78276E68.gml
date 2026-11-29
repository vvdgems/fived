sprite = spr_nothing;
dialogue =
[
	"It seems the human is here.",
	"I am glad we have maintained \na stable timeline.",
	"I will keep my research on you.",
	"Please express interest in the items \navailable for exchange."
]

post_talk_event = true;

pt_which = shop;
pt_argument_one = 
[
	{ name: "Hot Ice",   price: 30 },
	{ name: "Dodeca Candy",    price: 50 },
	{ name: "Rest Towel", price: 25 }
	
];
pt_argument_two	= 
[
	{ name: "The Lab",   dialogue: global.dialogue_lab },
	{ name: "Items",  children:
		[
			{ name: "Hot Ice", dialogue: global.dialogue_hice },
			{ name: "Dodeca Candy",   dialogue: global.dialogue_candy },
			{ name: "Rest Towel",   dialogue: global.dialogue_towel }
		]
	},
	{ name: "What are you?",     dialogue: global.dialogue_me },
	{ name: "This Place",     dialogue: global.dialogue_five }
];
pt_argument_three = 0;