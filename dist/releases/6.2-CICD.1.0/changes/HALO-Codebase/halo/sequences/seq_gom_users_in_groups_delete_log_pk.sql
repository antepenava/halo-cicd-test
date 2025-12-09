-- liquibase formatted sql
-- changeset HALO:1764328932852 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_users_in_groups_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_users_in_groups_delete_log_pk.sql:null:d440cda0bce0fd6ace3e885c611109946da77332:create

create sequence halo.seq_gom_users_in_groups_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

