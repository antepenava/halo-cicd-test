-- liquibase formatted sql
-- changeset HALO:1764328919691 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_wf_id_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_wf_id_seq.sql:null:313e02dba2d06af1f03cb9d51ace7853cda18e82:create

create sequence halo.gom_wf_id_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

