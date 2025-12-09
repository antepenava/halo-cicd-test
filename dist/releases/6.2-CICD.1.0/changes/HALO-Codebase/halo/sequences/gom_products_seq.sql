-- liquibase formatted sql
-- changeset HALO:1764328917948 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_products_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_products_seq.sql:null:ebeeb5d77cb2628856b01affdbabe70a4d26fc0b:create

create sequence halo.gom_products_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

