-- liquibase formatted sql
-- changeset HALO:1764328945309 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_atc_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_atc_pk.sql:null:d9d998228787abd5d25dc2fd19e27098f9d8e8a0:create

create sequence halo.seq_mpd_mp_atc_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

