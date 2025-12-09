-- liquibase formatted sql
-- changeset HALO:1764328923409 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_collection_x_prd_flat_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_collection_x_prd_flat_pk.sql:null:e5348e75d152c635b2795ef86deaccafb565eca8:create

create sequence halo.seq_gom_collection_x_prd_flat_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

