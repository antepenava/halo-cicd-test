-- liquibase formatted sql
-- changeset HALO:1764328946693 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_pp_ing_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_pp_ing_pk.sql:null:b2e6b37141a0ce60ae1dfbdc376be60a8e962e0e:create

create sequence halo.seq_mpd_mp_pp_ing_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

