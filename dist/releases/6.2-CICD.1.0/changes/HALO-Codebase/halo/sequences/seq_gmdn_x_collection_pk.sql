-- liquibase formatted sql
-- changeset HALO:1764328922462 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_x_collection_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_x_collection_pk.sql:null:91b4cd8eac344f460fbd0b54d2d44f5cbe7960db:create

create sequence halo.seq_gmdn_x_collection_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

