-- liquibase formatted sql
-- changeset HALO:1764328931254 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_x_product_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_x_product_temp_audit_pk.sql:null:d32c328645d4e45153e0ccb682a4aae5380fe468:create

create sequence halo.seq_gom_process_master_x_product_temp_audit_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

