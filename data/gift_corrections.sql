-- Gift Pokemon checked against Serebii's gift lists and PokeAPI.
-- Brilliant Diamond / Shining Pearl
delete from lottolocke.master_encounters where id=3857 and pokemon='Togepi' and route='Eterna City' and method='gift';      -- Platinum only
delete from lottolocke.master_encounters where id=5478 and pokemon='Porygon' and route='Veilstone City' and method='gift';  -- Platinum only
update lottolocke.master_encounters set route='Hearthome City' where id=4867 and pokemon='Happiny' and route='Solaceon Town';
update lottolocke.master_encounters set section='Post-game' where id=4866 and pokemon='Eevee' and route='Hearthome City';    -- needs the National Dex
update lottolocke.wheels set section='Post-game' where id=686 and pokemon='Eevee' and version='BothBDSP';
-- HeartGold / SoulSilver: the Togepi egg was missing, though Togepi is on Bugsy's wheel
insert into lottolocke.master_encounters(id,section,route,pokemon,version,method)
  select 700,'Bugsy','Violet City','Togepi','BothHGSS','gift' where not exists(select 1 from lottolocke.master_encounters where id=700 or (route='Violet City' and version='BothHGSS'));
-- FireRed/LeafGreen and HeartGold/SoulSilver gifts were never labelled as gifts
update lottolocke.master_encounters set method='gift' where method is null and (
  (version='Both' and (id,pokemon) in ((31,'Magikarp'),(138,'Eevee'),(231,'Lapras'),(232,'Hitmonchan'),(233,'Hitmonlee'),(278,'Aerodactyl'),(279,'Kabuto'),(280,'Omanyte'),(567,'Togepi')))
  or (version='BothHGSS' and (id,pokemon) in ((871,'Eevee'),(1122,'Tyrogue'),(1496,'Bulbasaur'),(1497,'Charmander'),(1498,'Squirtle'))));
