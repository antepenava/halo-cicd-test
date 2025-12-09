-- liquibase formatted sql
-- changeset HALO:1764328939929 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_contact_info_reporter_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_contact_info_reporter_delete_log_pk.sql:null:2cff3a85fcd50a6fd830d0f521c98eee8eea6869:create

create sequence halo.seq_mir_contact_info_reporter_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

