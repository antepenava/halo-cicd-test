-- liquibase formatted sql
-- changeset HALO:1764328938149 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_smq_config_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_smq_config_delete_log_pk.sql:null:f1d7f30c04a1c4a4e3542d57b49740f4823c4a4e:create

create sequence halo.seq_meddra_smq_config_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

