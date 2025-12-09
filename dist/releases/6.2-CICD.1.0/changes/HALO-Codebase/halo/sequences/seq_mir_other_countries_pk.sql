-- liquibase formatted sql
-- changeset HALO:1764328942882 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_other_countries_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_other_countries_pk.sql:null:f081a2d01335f536efa0025be139b49b77820b4d:create

create sequence halo.seq_mir_other_countries_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

