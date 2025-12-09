-- liquibase formatted sql
-- changeset HALO:1764328916526 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_linked_products_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_linked_products_seq.sql:null:e3cce27701b02361e5261b769ed517a0b34b8494:create

create sequence halo.gom_linked_products_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

