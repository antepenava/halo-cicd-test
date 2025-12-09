-- liquibase formatted sql
-- changeset HALO:1764328922791 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_agreements_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_agreements_delete_log_pk.sql:null:a00347b6b83e9c9baa8feb95b92fbfa91558b492:create

create sequence halo.seq_gom_agreements_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

