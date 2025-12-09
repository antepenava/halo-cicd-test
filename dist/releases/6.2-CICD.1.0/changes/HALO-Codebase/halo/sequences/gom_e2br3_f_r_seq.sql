-- liquibase formatted sql
-- changeset HALO:1764328915437 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_f_r_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_f_r_seq.sql:null:ee6ec2c8a3f2a0ab98ed0a27ad3481a6c70d65f7:create

create sequence halo.gom_e2br3_f_r_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

