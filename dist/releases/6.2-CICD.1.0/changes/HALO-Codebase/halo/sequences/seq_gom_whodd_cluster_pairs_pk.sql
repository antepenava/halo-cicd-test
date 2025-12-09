-- liquibase formatted sql
-- changeset HALO:1764328933419 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_whodd_cluster_pairs_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_whodd_cluster_pairs_pk.sql:null:dd2b4a279376264236af46264aad010b36b6df48:create

create sequence halo.seq_gom_whodd_cluster_pairs_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 2000 order nocycle nokeep noscale global;

