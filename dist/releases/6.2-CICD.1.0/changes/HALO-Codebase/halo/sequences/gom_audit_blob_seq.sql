-- liquibase formatted sql
-- changeset HALO:1764328912935 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_audit_blob_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_audit_blob_seq.sql:null:4731c42119c43c05b549a16d53985320ecf8eb7c:create

create sequence halo.gom_audit_blob_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

