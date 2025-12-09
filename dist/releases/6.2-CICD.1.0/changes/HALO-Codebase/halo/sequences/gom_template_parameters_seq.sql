-- liquibase formatted sql
-- changeset HALO:1764328919015 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_template_parameters_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_template_parameters_seq.sql:null:7e5ca4191a1d9730500f20a237dff48427f7eac9:create

create sequence halo.gom_template_parameters_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

