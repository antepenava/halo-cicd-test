-- liquibase formatted sql
-- changeset HALO:1764328918059 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_reportexport.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_reportexport.sql:null:770b08a21da085d44c2265029e660dab5fa2e5e1:create

create sequence halo.gom_reportexport minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

