-- liquibase formatted sql
-- changeset HALO:1764328934587 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_imdrf_map_meddra_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_imdrf_map_meddra_pk.sql:null:a5ba02a0de9ace9a97d8bb9ee4f7ccc23453bfa0:create

create sequence halo.seq_imdrf_map_meddra_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

