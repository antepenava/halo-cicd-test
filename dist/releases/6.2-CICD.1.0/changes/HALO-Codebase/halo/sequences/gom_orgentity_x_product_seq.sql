-- liquibase formatted sql
-- changeset HALO:1764328917272 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_orgentity_x_product_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_orgentity_x_product_seq.sql:null:2e3b18d1237bca2ad70d2a391fabbc1b0d830d40:create

create sequence halo.gom_orgentity_x_product_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

