-- liquibase formatted sql
-- changeset HALO:1764328925278 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2bfda_b_4_k_20_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2bfda_b_4_k_20_delete_log_pk.sql:null:fb2ddde1a04b868b577bd96f2920334da9c09ca0:create

create sequence halo.seq_gom_e2bfda_b_4_k_20_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

