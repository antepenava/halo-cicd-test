-- liquibase formatted sql
-- changeset HALO:1764328918546 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_rms_x_rmd_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_rms_x_rmd_seq.sql:null:cf0d8ae8210895679fcf627da799953e8c39228f:create

create sequence halo.gom_rms_x_rmd_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

