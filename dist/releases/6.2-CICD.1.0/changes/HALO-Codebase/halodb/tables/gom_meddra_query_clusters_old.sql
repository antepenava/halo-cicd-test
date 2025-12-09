-- liquibase formatted sql
-- changeset HALODB:1764329664688 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_meddra_query_clusters_old.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_meddra_query_clusters_old.sql:null:9cac935e5736109cf05d6dd8249c461f3faa0b2b:create

create table halodb.gom_meddra_query_clusters_old (
    id               number default halo.seq_gom_meddra_query_clusters_pk.nextval not null enable,
    master_id        number,
    linked_master_id number,
    cluster_name     varchar2(100 byte)
);

