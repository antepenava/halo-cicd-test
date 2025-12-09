-- liquibase formatted sql
-- changeset HALO:1764328930244 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_orgentity_x_orgentity_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_orgentity_x_orgentity_delete_log_pk.sql:null:f3af7fae55a088743d97f093d14dbe4d91fe9582:create

create sequence halo.seq_gom_orgentity_x_orgentity_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

