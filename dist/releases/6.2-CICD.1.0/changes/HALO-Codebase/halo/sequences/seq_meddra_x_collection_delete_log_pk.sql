-- liquibase formatted sql
-- changeset HALO:1764328939420 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_x_collection_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_x_collection_delete_log_pk.sql:null:ed61fb9900a9c8f736327b599461205ed0d73002:create

create sequence halo.seq_meddra_x_collection_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

