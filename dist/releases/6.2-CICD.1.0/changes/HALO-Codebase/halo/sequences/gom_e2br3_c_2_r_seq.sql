-- liquibase formatted sql
-- changeset HALO:1764328914495 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_c_2_r_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_c_2_r_seq.sql:null:e53a924ce05704c5036ec3067b4a5e70871b4df7:create

create sequence halo.gom_e2br3_c_2_r_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

