-- liquibase formatted sql
-- changeset HALO:1764328946230 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_name_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_name_pk.sql:null:be98edf73d67f57836b76d52138af3e8b3bff2e8:create

create sequence halo.seq_mpd_mp_name_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

