-- liquibase formatted sql
-- changeset HALO:1764328912722 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_app_log_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_app_log_seq.sql:null:3964af124ee3273b4808e3c718ad446f57002c71:create

create sequence halo.gom_app_log_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

