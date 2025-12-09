-- liquibase formatted sql
-- changeset HALO:1764328931124 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_x_product_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_x_product_delete_log_pk.sql:null:c99c73cd8fc84fdb5523efbcd713f1ca5f37d975:create

create sequence halo.seq_gom_process_master_x_product_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

