-- In-game NPC trades. Left out: Lt. Surge's Pikachu-for-Pikachu and Jasmine's any-Pokemon-for-Steelix (HGSS).
insert into lottolocke.trades(give,receive,version)
select v.* from (values
 ('Bellsprout','Onix','BothHGSS'),('Drowzee','Machop','BothHGSS'),('Krabby','Voltorb','BothHGSS'),
 ('Dragonair','Dodrio','BothHGSS'),('Haunter','Xatu','BothHGSS'),('Dugtrio','Magneton','BothHGSS'),
 ('Forretress','Beldum','BothHGSS'),('Bonsly','Rhyhorn','BothHGSS'),
 ('Machop','Abra','BothBDSP'),('Buizel','Chatot','BothBDSP'),('Medicham','Haunter','BothBDSP'),('Finneon','Magikarp','BothBDSP')
) v(give,receive,version)
where not exists (select 1 from lottolocke.trades t where t.give=v.give and t.receive=v.receive and t.version=v.version);
