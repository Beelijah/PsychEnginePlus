package options;

class PsychEnginePlusState extends BaseOptionsMenu
{
	public function new()
	{
		title = Language.getPhrase('gameplay_menu', 'Psych Engine Plus Settings');
		rpcTitle = 'Gameplay Settings Menu'; //for Discord Rich Presence

		//var option:Option = new Option(
		//	'NAMESTRING',                              //Name
		//	'DESCRIPTIONSTRING',                       //Description
		//	'SAVEVAR',                                 //Save data variable name
		//	 BOOL);                                    //Variable type
		//addOption(option);

		var option:Option = new Option('Better Stats',
			'If checked, Better Stats will be enabled.\nDisable this if it breaks mods.',
			'betterStats',
			BOOL);
		addOption(option);

		var option:Option = new Option('Better Stats Score',
			'If checked, Better Stats will have score.\nThis option only affects the game if Better Stats is enabled.',
			'betterStatsScore',
			BOOL);
		addOption(option);

		var option:Option = new Option('Better Stats Note Ratings',
			'If checked, Better Stats will show you each note pressed.\nThis option only affects the game if Better Stats is enabled.',
			'betterStatsNotes',
			BOOL);
		addOption(option);

		var option:Option = new Option('Better Stats Note Size',
			'Changes the note rating size in Better Stats.\nThis option only affects the game if Better Stats & Note Ratings is enabled.',
			'betterStatsSize',
			INT);
			option.scrollSpeed = 16;
			option.minValue = 16;
			option.maxValue = 48;
		addOption(option);

		var option:Option = new Option('Pause Menu Plus',
			'If checked, the pause menu will be modified.',
			'pauseEnhanced',
			BOOL);
		addOption(option);

		// var option:Option = new Option('Hitsound Volume',
		// 	'Funny notes does \"Tick!\" when you hit them.',
		// 	'hitsoundVolume',
		// 	PERCENT);
		// addOption(option);
		// option.scrollSpeed = 1.6;
		// option.minValue = 0.0;
		// option.maxValue = 1;
		// option.changeValue = 0.1;
		// option.decimals = 1;
		// option.onChange = onChangeHitsoundVolume;

		// var option:Option = new Option('Rating Offset',
		// 	'Changes how late/early you have to hit for a "Sick!"\nHigher values mean you have to hit later.',
		// 	'ratingOffset',
		// 	INT);
		// option.displayFormat = '%vms';
		// option.scrollSpeed = 20;
		// option.minValue = -30;
		// option.maxValue = 30;
		// addOption(option);

		// var option:Option = new Option('Sick! Hit Window',
		// 	'Changes the amount of time you have\nfor hitting a "Sick!" in milliseconds.',
		// 	'sickWindow',
		// 	FLOAT);
		// option.displayFormat = '%vms';
		// option.scrollSpeed = 15;
		// option.minValue = 15.0;
		// option.maxValue = 45.0;
		// option.changeValue = 0.1;
		// addOption(option);

		super();
	}

	function onChangeHitsoundVolume()
		FlxG.sound.play(Paths.sound('hitsound'), ClientPrefs.data.hitsoundVolume);

	function onChangeAutoPause()
		FlxG.autoPause = ClientPrefs.data.autoPause;
}
