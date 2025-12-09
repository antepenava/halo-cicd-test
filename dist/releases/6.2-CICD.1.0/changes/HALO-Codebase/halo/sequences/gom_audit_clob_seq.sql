-- liquibase formatted sql
-- changeset HALO:1764328912998 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_audit_clob_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_audit_clob_seq.sql:null:cbbde0061b794fe8c33904074b54bedd7dbb0c35:create

create sequence halo.gom_audit_clob_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

