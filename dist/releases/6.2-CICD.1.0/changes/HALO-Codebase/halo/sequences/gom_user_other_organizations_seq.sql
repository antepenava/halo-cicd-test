-- liquibase formatted sql
-- changeset HALO:1764328919328 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_user_other_organizations_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_user_other_organizations_seq.sql:null:b0f41d7eb9c686bfa56e02498517f3264991d572:create

create sequence halo.gom_user_other_organizations_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

