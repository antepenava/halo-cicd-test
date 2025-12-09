-- liquibase formatted sql
-- changeset HALO:1764328929901 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_meddra_query_clusters_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_meddra_query_clusters_pk.sql:null:06d6d94f17cd3882d2148902d3aee310604f7c00:create

create sequence halo.seq_gom_meddra_query_clusters_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

