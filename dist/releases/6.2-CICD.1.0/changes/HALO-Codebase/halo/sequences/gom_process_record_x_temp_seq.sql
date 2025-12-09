-- liquibase formatted sql
-- changeset HALO:1764328917836 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_process_record_x_temp_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_process_record_x_temp_seq.sql:null:4f9081c4bbac2254e6fb7303ee92b348d6de6a96:create

create sequence halo.gom_process_record_x_temp_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

