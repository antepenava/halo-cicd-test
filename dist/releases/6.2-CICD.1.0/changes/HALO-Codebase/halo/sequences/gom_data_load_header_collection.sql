-- liquibase formatted sql
-- changeset HALO:1764328913773 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_data_load_header_collection.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_data_load_header_collection.sql:null:4b7fb9bbc26790f282c2dd087d8db0a0548e8cd2:create

create sequence halo.gom_data_load_header_collection minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

