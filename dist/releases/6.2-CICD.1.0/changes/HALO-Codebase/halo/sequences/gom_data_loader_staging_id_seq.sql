-- liquibase formatted sql
-- changeset HALO:1764328913905 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_data_loader_staging_id_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_data_loader_staging_id_seq.sql:null:7ea9024847c0bd4388addb533e79222898c77a9e:create

create sequence halo.gom_data_loader_staging_id_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

