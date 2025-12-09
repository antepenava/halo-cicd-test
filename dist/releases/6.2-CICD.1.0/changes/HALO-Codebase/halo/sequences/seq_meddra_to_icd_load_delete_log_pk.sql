-- liquibase formatted sql
-- changeset HALO:1764328939103 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_to_icd_load_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_to_icd_load_delete_log_pk.sql:null:79d772e9ff0b32f0349c56125188f0b06ac50ac2:create

create sequence halo.seq_meddra_to_icd_load_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

