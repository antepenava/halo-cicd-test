-- liquibase formatted sql
-- changeset HALO:1764328916253 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_fu_intake_staging_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_fu_intake_staging_seq.sql:null:5c9259c8c9106bf7977cc852c48ef616cf52c749:create

create sequence halo.gom_fu_intake_staging_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

