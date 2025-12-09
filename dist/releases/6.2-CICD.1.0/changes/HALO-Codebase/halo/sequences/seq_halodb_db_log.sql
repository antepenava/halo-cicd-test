-- liquibase formatted sql
-- changeset HALO:1764328933657 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_halodb_db_log.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_halodb_db_log.sql:null:869dbf90634b8465de36ac93482cd780fd7d0627:create

create sequence halo.seq_halodb_db_log minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

