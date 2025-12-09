-- liquibase formatted sql
-- changeset HALO:1764328946813 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_pp_phpid_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_pp_phpid_pk.sql:null:9b6c946df2f73fc161ed17f530bc7100c5e4df70:create

create sequence halo.seq_mpd_mp_pp_phpid_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

