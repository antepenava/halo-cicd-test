-- liquibase formatted sql
-- changeset HALO:1764328946366 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_package_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_package_pk.sql:null:cff086023437cc90312f49e7c2fdc65c8dcb1094:create

create sequence halo.seq_mpd_mp_package_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

