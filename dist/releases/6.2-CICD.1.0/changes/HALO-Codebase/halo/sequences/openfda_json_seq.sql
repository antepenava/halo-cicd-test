-- liquibase formatted sql
-- changeset HALO:1764328920665 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\openfda_json_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/openfda_json_seq.sql:null:8a597652f7cd4e2b056ef21518057d4d0f3a4d53:create

create sequence halo.openfda_json_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

