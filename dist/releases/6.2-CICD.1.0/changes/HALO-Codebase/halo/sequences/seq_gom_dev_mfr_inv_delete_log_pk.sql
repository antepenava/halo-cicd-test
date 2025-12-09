-- liquibase formatted sql
-- changeset HALO:1764328924487 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_dev_mfr_inv_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_dev_mfr_inv_delete_log_pk.sql:null:f840ed6ba599976d472ca3d87305cae5782b42f2:create

create sequence halo.seq_gom_dev_mfr_inv_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

