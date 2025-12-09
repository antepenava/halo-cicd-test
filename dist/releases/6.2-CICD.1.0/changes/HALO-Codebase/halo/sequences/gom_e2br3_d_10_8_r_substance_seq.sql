-- liquibase formatted sql
-- changeset HALO:1764328914909 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_d_10_8_r_substance_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_d_10_8_r_substance_seq.sql:null:391b83c76a4a144132a06c06028715687f382deb:create

create sequence halo.gom_e2br3_d_10_8_r_substance_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

