-- Brilliant Diamond / Shining Pearl: Wayward Cave's basement needs Strength, usable after Byron's badge
update lottolocke.master_encounters set section='Candice' where version='BothBDSP' and route='Wayward Cave (Hidden Entrance)' and section='Maylene';
update lottolocke.wheels set section='Candice' where id=700 and pokemon='Gible' and version='BothBDSP';
