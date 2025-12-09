-- liquibase formatted sql
-- changeset HALO:1764328913967 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_data_loader_staging_loadid_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_data_loader_staging_loadid_seq.sql:null:dbc12cb508281642d1a9acb7f8f76992c5b2e537:create

create sequence halo.gom_data_loader_staging_loadid_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

