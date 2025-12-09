-- liquibase formatted sql
-- changeset HALO:1764328945703 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_ind_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_ind_delete_log_pk.sql:null:78fc1657995c47263a60e0330bb8d2fffa4f40b8:create

create sequence halo.seq_mpd_mp_ind_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

