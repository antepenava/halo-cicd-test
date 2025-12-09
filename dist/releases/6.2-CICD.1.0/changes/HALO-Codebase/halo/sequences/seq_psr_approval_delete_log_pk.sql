-- liquibase formatted sql
-- changeset HALO:1764328950077 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_psr_approval_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_psr_approval_delete_log_pk.sql:null:820bf2b99f13fe6d8a4643008ff156070d6beec9:create

create sequence halo.seq_psr_approval_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

