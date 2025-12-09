-- liquibase formatted sql
-- changeset HALO:1764328950941 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_trend_batch_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_trend_batch_delete_log_pk.sql:null:0c9e9cee35b374b587d28c7ac6ae2a28212d35cf:create

create sequence halo.seq_trend_batch_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

