-- liquibase formatted sql
-- changeset HALO:1764328945971 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_mpid_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_mpid_delete_log_pk.sql:null:b40f8133aae005edf304e1f1d95d919f9755a8af:create

create sequence halo.seq_mpd_mp_mpid_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

