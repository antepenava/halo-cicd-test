-- liquibase formatted sql
-- changeset HALO:1764328943863 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_reporter_details_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_reporter_details_delete_log_pk.sql:null:0bfa071ad795712d48eeb3a48e2a73e9cd2be4d5:create

create sequence halo.seq_mir_reporter_details_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

