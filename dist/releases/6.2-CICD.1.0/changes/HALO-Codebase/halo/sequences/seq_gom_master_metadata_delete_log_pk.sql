-- liquibase formatted sql
-- changeset HALO:1764328929571 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_master_metadata_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_master_metadata_delete_log_pk.sql:null:fd07d0a46fceefe51ba2b60c12735950eb8effde:create

create sequence halo.seq_gom_master_metadata_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

