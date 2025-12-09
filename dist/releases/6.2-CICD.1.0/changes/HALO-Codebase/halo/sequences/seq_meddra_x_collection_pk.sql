-- liquibase formatted sql
-- changeset HALO:1764328939475 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_x_collection_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_x_collection_pk.sql:null:e95d2fd758b9ed1d89fa23d7bad0091d21372513:create

create sequence halo.seq_meddra_x_collection_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

