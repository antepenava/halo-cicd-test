-- liquibase formatted sql
-- changeset HALO:1764328936272 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_release_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_release_pk.sql:null:ff20b3ea3d30b6a6ea5f65d83878c7d4f51e96b0:create

create sequence halo.seq_meddra_release_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

