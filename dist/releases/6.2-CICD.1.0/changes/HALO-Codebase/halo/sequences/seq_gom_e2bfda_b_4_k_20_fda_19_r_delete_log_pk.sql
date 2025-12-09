-- liquibase formatted sql
-- changeset HALO:1764328925344 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_pk.sql:null:69cac425f2b4b963b67f9bb8c04594788668b796:create

create sequence halo.seq_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

