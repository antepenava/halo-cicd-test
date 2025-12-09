-- liquibase formatted sql
-- changeset HALO:1764328915116 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_d_8_r_substance_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_d_8_r_substance_seq.sql:null:0d81beb86e29669b7f98ac5eb8eea9898fbb6461:create

create sequence halo.gom_e2br3_d_8_r_substance_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

