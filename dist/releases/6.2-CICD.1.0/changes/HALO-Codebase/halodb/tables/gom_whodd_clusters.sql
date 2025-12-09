-- liquibase formatted sql
-- changeset HALODB:1764329676776 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_whodd_clusters.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_whodd_clusters.sql:null:16d6a5f833d111db27b5c3a4f685ad2d0a3e390e:create

create table halodb.gom_whodd_clusters (
    gom_whodd_cluster_id   number(10, 0) default ( halo.seq_gom_whodd_clusters_pk.nextval ) not null enable,
    term_collection_count  number(5, 0) default 2 not null enable,
    cluster_threshold_low  number not null enable,
    cluster_threshold_high number not null enable,
    temporary_ind          number(1, 0) default 0,
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    contained_clusters_ind number(1, 0) default 0
);

create unique index halodb.idx_gom_whodd_clusters_id_pk on
    halodb.gom_whodd_clusters (
        gom_whodd_cluster_id
    );

alter table halodb.gom_whodd_clusters
    add constraint gom_whodd_clusters_id_pk
        primary key ( gom_whodd_cluster_id )
            using index halodb.idx_gom_whodd_clusters_id_pk enable;

