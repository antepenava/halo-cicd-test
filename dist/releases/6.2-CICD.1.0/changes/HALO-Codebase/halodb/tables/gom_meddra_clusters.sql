-- liquibase formatted sql
-- changeset HALODB:1764329664278 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_meddra_clusters.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_meddra_clusters.sql:null:0f31ce87484e0791cafd98df9ccb17e46a7376af:create

create table halodb.gom_meddra_clusters (
    gom_meddra_cluster_id  number(10, 0) default ( halo.seq_gom_meddra_clusters_pk.nextval ) not null enable,
    term_collection_count  number(5, 0) default 2 not null enable,
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    cluster_threshold_low  number not null enable,
    cluster_threshold_high number not null enable,
    term_collection_type   varchar2(10 byte),
    temporary_ind          number(1, 0) default 0,
    contained_clusters_ind number(1, 0) default 0
);

create unique index halodb.idx_gom_meddra_clusters_id_pk on
    halodb.gom_meddra_clusters (
        gom_meddra_cluster_id
    );

alter table halodb.gom_meddra_clusters
    add constraint gom_meddra_clusters_id_pk
        primary key ( gom_meddra_cluster_id )
            using index halodb.idx_gom_meddra_clusters_id_pk enable;

