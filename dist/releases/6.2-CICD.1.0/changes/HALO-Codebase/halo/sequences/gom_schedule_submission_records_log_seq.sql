-- liquibase formatted sql
-- changeset HALO:1764328918790 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_schedule_submission_records_log_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_schedule_submission_records_log_seq.sql:null:05fff7a269c3c03807dd9c638d208ff44c303f28:create

create sequence halo.gom_schedule_submission_records_log_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

