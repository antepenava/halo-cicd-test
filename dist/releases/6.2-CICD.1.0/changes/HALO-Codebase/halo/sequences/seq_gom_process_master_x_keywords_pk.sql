-- liquibase formatted sql
-- changeset HALO:1764328931057 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_x_keywords_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_x_keywords_pk.sql:null:e06474798087a4794c97dae3fdb0584ef744ea39:create

create sequence halo.seq_gom_process_master_x_keywords_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

