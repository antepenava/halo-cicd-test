-- liquibase formatted sql
-- changeset HALO:1764328923348 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_collection_x_prd_flat_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_collection_x_prd_flat_delete_log_pk.sql:null:be1da1a6b67fd7e1d975f1946bfb46deaf844bde:create

create sequence halo.seq_gom_collection_x_prd_flat_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

