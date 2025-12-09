-- liquibase formatted sql
-- changeset HALO:1764328947606 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_pi_link_mp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_pi_link_mp_pk.sql:null:b413258ff46581f9404273c24b927f450e893f78:create

create sequence halo.seq_mpd_pi_link_mp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

