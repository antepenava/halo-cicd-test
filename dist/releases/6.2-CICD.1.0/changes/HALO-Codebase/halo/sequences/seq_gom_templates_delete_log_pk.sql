-- liquibase formatted sql
-- changeset HALO:1764328932428 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_templates_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_templates_delete_log_pk.sql:null:9246f0eb446cb685fabf050cd5e71135beae9e33:create

create sequence halo.seq_gom_templates_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

