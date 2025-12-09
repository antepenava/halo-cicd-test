-- liquibase formatted sql
-- changeset HALO:1764328921751 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_collection_x_collection_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_collection_x_collection_delete_log_pk.sql:null:98b7c913ad202478562b1feada17dba075a6c84f:create

create sequence halo.seq_gmdn_collection_x_collection_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

