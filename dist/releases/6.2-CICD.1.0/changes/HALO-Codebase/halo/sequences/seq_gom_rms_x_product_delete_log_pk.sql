-- liquibase formatted sql
-- changeset HALO:1764328931974 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_rms_x_product_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_rms_x_product_delete_log_pk.sql:null:21ed63480a0a213a13f1dea429b25d07eaf32c7c:create

create sequence halo.seq_gom_rms_x_product_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

