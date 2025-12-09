-- liquibase formatted sql
-- changeset HALO:1764328919261 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_training_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_training_seq.sql:null:d63c4a72bee8409f9f6d38304baf5dd329c2b976:create

create sequence halo.gom_training_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

