-- liquibase formatted sql
-- changeset HALO:1764328945896 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_license_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_license_pk.sql:null:2d6c96b8fd93a867328d84e74d97bed84d060a1a:create

create sequence halo.seq_mpd_mp_license_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

