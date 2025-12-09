-- liquibase formatted sql
-- changeset HALO:1764328930734 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_linked_records_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_linked_records_delete_log_pk.sql:null:d365679d2300129c64914aaa42785bb6439a29e5:create

create sequence halo.seq_gom_process_master_linked_records_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by
1 /* start with n */ nocache order nocycle nokeep noscale global;

