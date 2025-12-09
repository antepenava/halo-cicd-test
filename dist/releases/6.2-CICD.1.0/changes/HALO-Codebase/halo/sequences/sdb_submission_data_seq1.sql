-- liquibase formatted sql
-- changeset HALO:1764328920989 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\sdb_submission_data_seq1.sql
-- sqlcl_snapshot src/database/halo/sequences/sdb_submission_data_seq1.sql:null:1293702e2db94f7a3f5d3bc6d416a4397df3259e:create

create sequence halo.sdb_submission_data_seq1 minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

