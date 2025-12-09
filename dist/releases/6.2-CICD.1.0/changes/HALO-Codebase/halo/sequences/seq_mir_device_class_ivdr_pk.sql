-- liquibase formatted sql
-- changeset HALO:1764328940656 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_device_class_ivdr_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_device_class_ivdr_pk.sql:null:9fcce7029a1446ba8890cc38bdbad28ee8d7fac3:create

create sequence halo.seq_mir_device_class_ivdr_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

