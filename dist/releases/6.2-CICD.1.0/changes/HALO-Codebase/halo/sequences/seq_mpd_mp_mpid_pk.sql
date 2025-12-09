-- liquibase formatted sql
-- changeset HALO:1764328946036 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_mpid_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_mpid_pk.sql:null:f9f9c4dfb9a7ada9795abcc4add3a40794b97359:create

create sequence halo.seq_mpd_mp_mpid_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

