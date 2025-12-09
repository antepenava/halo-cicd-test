-- liquibase formatted sql
-- changeset HALO:1764328921686 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_collection_x_collection.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_collection_x_collection.sql:null:5223cb6a6d3c2087770ce769735b5c6e1fb598aa:create

create sequence halo.seq_gmdn_collection_x_collection minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

