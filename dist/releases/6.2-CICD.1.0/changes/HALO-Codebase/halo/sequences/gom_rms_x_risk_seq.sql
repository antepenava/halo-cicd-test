-- liquibase formatted sql
-- changeset HALO:1764328918482 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_rms_x_risk_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_rms_x_risk_seq.sql:null:ad9c4993c637b1d364a60c13d99f85852975a552:create

create sequence halo.gom_rms_x_risk_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

