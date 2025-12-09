-- liquibase formatted sql
-- changeset HALO:1764328919141 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_tenants_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_tenants_seq.sql:null:42b494e6b91eacaade7a33761b746c5c5fe5fc24:create

create sequence halo.gom_tenants_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

