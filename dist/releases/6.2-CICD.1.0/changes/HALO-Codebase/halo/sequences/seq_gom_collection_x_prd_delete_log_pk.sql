-- liquibase formatted sql
-- changeset HALO:1764328923281 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_collection_x_prd_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_collection_x_prd_delete_log_pk.sql:null:082c713b69ddc993bda5e7d4d19ffb80e621b425:create

create sequence halo.seq_gom_collection_x_prd_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

