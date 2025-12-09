-- liquibase formatted sql
-- changeset HALO:1764328918421 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_rms_x_product_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_rms_x_product_seq.sql:null:19891d0026f53d3ef8945fa510d6130c043b3ed0:create

create sequence halo.gom_rms_x_product_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

