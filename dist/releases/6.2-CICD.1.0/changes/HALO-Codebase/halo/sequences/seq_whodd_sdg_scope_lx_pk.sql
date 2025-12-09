-- liquibase formatted sql
-- changeset HALO:1764328958940 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_scope_lx_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_scope_lx_pk.sql:null:2d7924e5ffe3587448f5a642bb3e791446345fda:create

create sequence halo.seq_whodd_sdg_scope_lx_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

