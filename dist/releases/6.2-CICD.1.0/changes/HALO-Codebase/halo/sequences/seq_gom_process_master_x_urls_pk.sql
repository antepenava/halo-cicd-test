-- liquibase formatted sql
-- changeset HALO:1764328931471 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_x_urls_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_x_urls_pk.sql:null:1e26cb13f0d1861a45661dfb30b6bb27dd965332:create

create sequence halo.seq_gom_process_master_x_urls_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

