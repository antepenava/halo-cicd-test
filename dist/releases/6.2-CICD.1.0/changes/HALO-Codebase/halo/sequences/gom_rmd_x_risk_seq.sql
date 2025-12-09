-- liquibase formatted sql
-- changeset HALO:1764328918235 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_rmd_x_risk_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_rmd_x_risk_seq.sql:null:8421cb4bd0502b8e4ae668afc42b1e11dc9427f0:create

create sequence halo.gom_rmd_x_risk_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

