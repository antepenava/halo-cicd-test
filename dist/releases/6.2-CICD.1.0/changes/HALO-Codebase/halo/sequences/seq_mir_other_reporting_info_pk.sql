-- liquibase formatted sql
-- changeset HALO:1764328942944 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_other_reporting_info_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_other_reporting_info_pk.sql:null:efc5862e816e35041d54e7c3256d0eaa674dfc48:create

create sequence halo.seq_mir_other_reporting_info_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

