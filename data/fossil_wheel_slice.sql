-- Blaine's wheel: one "Omanyte/Kabuto" slice in place of two, because you only get one of the Mt. Moon fossils.
delete from lottolocke.wheels where section='Blaine' and pokemon in ('Omanyte','Kabuto') and version in ('Both','BothLGPE');
insert into lottolocke.wheels(section,pokemon,version) select 'Blaine','Omanyte/Kabuto',v from (values ('Both'),('BothLGPE')) x(v)
  where not exists (select 1 from lottolocke.wheels where pokemon='Omanyte/Kabuto' and version=v);
