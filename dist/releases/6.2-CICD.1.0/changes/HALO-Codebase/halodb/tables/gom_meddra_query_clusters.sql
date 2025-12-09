-- liquibase formatted sql
-- changeset HALODB:1764329664501 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_meddra_query_clusters.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_meddra_query_clusters.sql:null:77d0324824db9fa7cb308b3e9267b1279bdb7957:create

create table halodb.gom_meddra_query_clusters (
    gom_meddra_query_clusters_id number default halo.seq_gom_meddra_query_clusters_pk.nextval not null enable,
    master_id                    number not null enable,
    revision                     number not null enable,
    linked_master_id             number not null enable,
    linked_revision              number not null enable,
    cluster_name                 varchar2(100 char),
    similarity                   number,
    last_modified_date           timestamp(6) default current_timestamp not null enable,
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    temporary_ind                number(1, 0) default 0
);

create unique index halodb.idx_gom_meddra_query_clusters_pk on
    halodb.gom_meddra_query_clusters (
        master_id,
        revision,
        linked_master_id,
        linked_revision,
        entity_id
    );

alter table halodb.gom_meddra_query_clusters
    add constraint gom_meddra_query_clusters_pk
        primary key ( master_id,
                      revision,
                      linked_master_id,
                      linked_revision,
                      entity_id )
            using index halodb.idx_gom_meddra_query_clusters_pk enable;

