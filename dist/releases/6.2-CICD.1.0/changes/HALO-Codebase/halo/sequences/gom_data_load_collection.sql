-- liquibase formatted sql
-- changeset HALO:1764328913712 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_data_load_collection.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_data_load_collection.sql:null:f89098824208f5e623fba143a29ae1b9fb7c04c2:create

create sequence halo.gom_data_load_collection minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

