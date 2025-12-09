-- liquibase formatted sql
-- changeset HALO:1764328917216 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_orgentity_x_orgentity_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_orgentity_x_orgentity_seq.sql:null:e7e9711f6c12debd2cc32cdf8cb624f6f96c86e6:create

create sequence halo.gom_orgentity_x_orgentity_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

