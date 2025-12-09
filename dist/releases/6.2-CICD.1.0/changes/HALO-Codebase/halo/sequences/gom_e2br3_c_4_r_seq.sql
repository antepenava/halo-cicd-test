-- liquibase formatted sql
-- changeset HALO:1764328914569 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_c_4_r_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_c_4_r_seq.sql:null:91d5f4eb26f24bea9a1e054d5cc5a564a0482f93:create

create sequence halo.gom_e2br3_c_4_r_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

