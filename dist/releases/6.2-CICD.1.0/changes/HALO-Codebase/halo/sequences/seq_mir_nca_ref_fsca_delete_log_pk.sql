-- liquibase formatted sql
-- changeset HALO:1764328942627 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_nca_ref_fsca_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_nca_ref_fsca_delete_log_pk.sql:null:6adc8b6a673143e30655f06816fdacbf4fbb451f:create

create sequence halo.seq_mir_nca_ref_fsca_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

