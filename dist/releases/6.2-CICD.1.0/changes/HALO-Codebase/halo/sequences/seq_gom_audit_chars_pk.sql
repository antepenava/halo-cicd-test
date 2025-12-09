-- liquibase formatted sql
-- changeset HALO:1764328923036 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_audit_chars_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_audit_chars_pk.sql:null:b6e08a16f4157e3b5b07611d676eded8b2b2578f:create

create sequence halo.seq_gom_audit_chars_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

