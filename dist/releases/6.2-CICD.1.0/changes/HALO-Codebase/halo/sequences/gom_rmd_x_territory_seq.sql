-- liquibase formatted sql
-- changeset HALO:1764328918359 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_rmd_x_territory_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_rmd_x_territory_seq.sql:null:f1f0b65632fbcd3cf6322a2e2eebe812dd5ee731:create

create sequence halo.gom_rmd_x_territory_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

