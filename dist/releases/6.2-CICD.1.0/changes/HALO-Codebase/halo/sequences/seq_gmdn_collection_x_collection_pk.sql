-- liquibase formatted sql
-- changeset HALO:1764328921807 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_collection_x_collection_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_collection_x_collection_pk.sql:null:40781b78b316fe353c770133f49b04f8af85f344:create

create sequence halo.seq_gmdn_collection_x_collection_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

