-- liquibase formatted sql
-- changeset HALO:1764328944977 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_message_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_message_delete_log_pk.sql:null:2f24fb2f0fcf6c9a3ef7225b8d8fe174daa98863:create

create sequence halo.seq_mpd_message_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

