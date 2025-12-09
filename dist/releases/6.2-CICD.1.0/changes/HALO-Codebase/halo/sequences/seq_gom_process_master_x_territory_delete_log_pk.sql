-- liquibase formatted sql
-- changeset HALO:1764328931397 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_x_territory_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_x_territory_delete_log_pk.sql:null:c360eca82e407ec89e8c608a0a4c042f01e2b56c:create

create sequence halo.seq_gom_process_master_x_territory_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

