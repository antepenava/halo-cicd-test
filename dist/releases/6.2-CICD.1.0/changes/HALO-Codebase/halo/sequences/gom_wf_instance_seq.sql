-- liquibase formatted sql
-- changeset HALO:1764328919746 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_wf_instance_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_wf_instance_seq.sql:null:667b48bc30ca43a11827f01c79c5c387e9c3bea6:create

create sequence halo.gom_wf_instance_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

