-- liquibase formatted sql
-- changeset HALO:1764328913068 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_audit_tables_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_audit_tables_seq.sql:null:33e6e14e4cc764800f7453f1675259dd67a3388a:create

create sequence halo.gom_audit_tables_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

