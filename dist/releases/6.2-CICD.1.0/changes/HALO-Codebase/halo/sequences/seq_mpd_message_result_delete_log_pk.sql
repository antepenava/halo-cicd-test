-- liquibase formatted sql
-- changeset HALO:1764328945112 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_message_result_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_message_result_delete_log_pk.sql:null:1b7e514aaa51d2518690ec6c0b23e860debbd508:create

create sequence halo.seq_mpd_message_result_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

