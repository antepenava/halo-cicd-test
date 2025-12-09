-- liquibase formatted sql
-- changeset HALO:1764328932622 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_user_other_organizations_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_user_other_organizations_delete_log_pk.sql:null:1ba8984b8966c9f40e07940988e73e8f3d8cd0a4:create

create sequence halo.seq_gom_user_other_organizations_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

