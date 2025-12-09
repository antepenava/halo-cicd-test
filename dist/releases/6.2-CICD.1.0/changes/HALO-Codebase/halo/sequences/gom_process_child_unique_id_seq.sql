-- liquibase formatted sql
-- changeset HALO:1764328917534 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_process_child_unique_id_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_process_child_unique_id_seq.sql:null:eb77833bdc9fff2c77737212caa48734075d5d22:create

create sequence halo.gom_process_child_unique_id_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

