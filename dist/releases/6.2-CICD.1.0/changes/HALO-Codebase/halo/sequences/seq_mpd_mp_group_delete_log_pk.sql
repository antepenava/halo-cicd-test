-- liquibase formatted sql
-- changeset HALO:1764328945572 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_group_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_group_delete_log_pk.sql:null:63b7dfe524c94e5a1ce304e56b393fc42113413f:create

create sequence halo.seq_mpd_mp_group_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

