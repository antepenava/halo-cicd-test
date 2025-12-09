-- liquibase formatted sql
-- changeset HALODB:1764329664622 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_meddra_query_clusters_dl.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_meddra_query_clusters_dl.sql:null:680bf394bb20423d660f3931fe3507cbb93b3315:create

create table halodb.gom_meddra_query_clusters_dl (
    gom_meddra_query_clusters_id number default halo.seq_gom_meddra_query_clusters_pk.nextval not null enable,
    master_id                    number,
    linked_master_id             number,
    ed_similarity                number,
    entity_id                    number default 1 not null enable,
    similarity                   number
);

