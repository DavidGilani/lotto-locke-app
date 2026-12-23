-- Wheel picks that are close to impossible to get when they come up. All stay catchable on their routes.
-- BDSP: honey-tree-only, 1% or less per 6-hour wait.
delete from lottolocke.wheels where version='BothBDSP' and section='Gardenia' and pokemon in ('Munchlax','Heracross');
-- Let's Go: gifts that need 30 / 50 / 60 catches, 1% spawns, and the Mt. Moon fossils (you only get to keep one).
delete from lottolocke.wheels where version in ('BothLGPE','LetsGoPikachu','LetsGoEevee')
  and (section,pokemon) in (('Misty','Bulbasaur'),('Surge','Charmander'),('Erika','Squirtle'),('Erika','Kangaskhan'),('Koga','Scyther'),('Koga','Pinsir'),
  ('Blaine','Omanyte'),('Blaine','Kabuto'),('Indigo Plateau','Nidoqueen'),('Indigo Plateau','Nidoking'),('Indigo Plateau','Exeggutor'));
-- Onix is 1% in Mt. Moon but 10% in Rock Tunnel.
update lottolocke.wheels set section='Erika' where version='BothLGPE' and section='Misty' and pokemon='Onix';
