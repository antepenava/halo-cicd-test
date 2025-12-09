-- liquibase formatted sql
-- changeset HALO:1764328918118 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_risk_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_risk_seq.sql:null:dccc1fcc3111f227e00ffeec13f4f3f27f58ea80:create

create sequence halo.gom_risk_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

