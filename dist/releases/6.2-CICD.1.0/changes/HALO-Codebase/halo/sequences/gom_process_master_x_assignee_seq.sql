-- liquibase formatted sql
-- changeset HALO:1764328917741 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_process_master_x_assignee_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_process_master_x_assignee_seq.sql:null:1d56ec43dff3fc52a092dd73930b86f86015e456:create

create sequence halo.gom_process_master_x_assignee_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

