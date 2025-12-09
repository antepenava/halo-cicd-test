-- liquibase formatted sql
-- changeset HALO:1764328920926 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\sdb_submission_data_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/sdb_submission_data_seq.sql:null:37f3012100aba06af61749b3c76798c4229fb0dd:create

create sequence halo.sdb_submission_data_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

