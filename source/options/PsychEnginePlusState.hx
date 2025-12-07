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

		var option:Option = new Option('Results Screen',
			'If unchecked, the results screen will be disabled.\nDisable this if it breaks mods.',
			'resultsScreen',
			BOOL);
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
