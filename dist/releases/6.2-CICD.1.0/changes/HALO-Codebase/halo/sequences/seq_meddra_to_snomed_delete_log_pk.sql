-- liquibase formatted sql
-- changeset HALO:1764328939231 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_to_snomed_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_to_snomed_delete_log_pk.sql:null:7ee1fa5d4fd66fc8d45e37d7c567d6ec0c605336:create

create sequence halo.seq_meddra_to_snomed_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

