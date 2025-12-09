-- liquibase formatted sql
-- changeset HALO:1764328930436 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_child_list_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_child_list_pk.sql:null:8e27eee7a2759d669b86b9785cbbe46d6f6749a7:create

create sequence halo.seq_gom_process_child_list_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

