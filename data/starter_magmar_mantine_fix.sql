-- HeartGold/SoulSilver: Oak only gives a Kanto starter after you beat Red
delete from lottolocke.wheels where version='BothHGSS' and section='Blue' and pokemon in ('Bulbasaur','Charmander','Squirtle');
update lottolocke.master_encounters set section='Red' where version='BothHGSS' and route='Pallet Town' and section='Blue' and pokemon in ('Bulbasaur','Charmander','Squirtle');
-- LeafGreen: Magmar is on Mt. Ember; Mantine is found surfing at Trainer Tower and Tanoby Ruins
update lottolocke.master_encounters set route='Mt. Ember',method='walk' where version='LeafGreen' and route='Power Plant' and pokemon='Magmar';
update lottolocke.master_encounters set route='Trainer Tower',method='surf' where version='LeafGreen' and route='Sevault Canyon' and pokemon='Mantine';
insert into lottolocke.master_encounters(id,section,route,pokemon,version,method)
  select (select max(id)+1 from lottolocke.master_encounters),'Post-game','Tanoby Ruins','Mantine','LeafGreen','surf'
  where not exists(select 1 from lottolocke.master_encounters where version='LeafGreen' and route='Tanoby Ruins' and pokemon='Mantine');
