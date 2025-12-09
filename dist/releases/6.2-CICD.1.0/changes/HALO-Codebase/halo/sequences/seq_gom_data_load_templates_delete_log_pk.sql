-- liquibase formatted sql
-- changeset HALO:1764328924104 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_data_load_templates_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_data_load_templates_delete_log_pk.sql:null:b4a8f3184fe0a04d9c830dea4a5c8e524ef1af31:create

create sequence halo.seq_gom_data_load_templates_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

