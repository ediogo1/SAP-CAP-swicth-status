sap.ui.require(
    [
        'sap/fe/test/JourneyRunner',
        'switchtest/test/integration/FirstJourney',
		'switchtest/test/integration/pages/SwitchesList',
		'switchtest/test/integration/pages/SwitchesObjectPage'
    ],
    function(JourneyRunner, opaJourney, SwitchesList, SwitchesObjectPage) {
        'use strict';
        var JourneyRunner = new JourneyRunner({
            // start index.html in web folder
            launchUrl: sap.ui.require.toUrl('switchtest') + '/index.html'
        });

       
        JourneyRunner.run(
            {
                pages: { 
					onTheSwitchesList: SwitchesList,
					onTheSwitchesObjectPage: SwitchesObjectPage
                }
            },
            opaJourney.run
        );
    }
);