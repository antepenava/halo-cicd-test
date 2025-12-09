-- liquibase formatted sql
-- changeset HALO:1764328917486 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_process_child_sequence_no_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_process_child_sequence_no_seq.sql:null:8c27643e45198e29ef0b000863b38b4f2aa9e25c:create

create sequence halo.gom_process_child_sequence_no_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

