-- liquibase formatted sql
-- changeset HALODB:1764329676672 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_whodd_cluster_pairs.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_whodd_cluster_pairs.sql:null:a7383620dfed7e7bdb52f640f0b0db40ce07c8d1:create

create table halodb.gom_whodd_cluster_pairs (
    gom_whodd_cluster_pairs_id number default halo.seq_gom_whodd_cluster_pairs_pk.nextval not null enable,
    master_id                  number not null enable,
    revision                   number not null enable,
    linked_master_id           number not null enable,
    linked_revision            number not null enable,
    cluster_name               varchar2(100 char),
    similarity                 number,
    temporary_ind              number(1, 0) default 0,
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_gom_whodd_cluster_pairs_pk on
    halodb.gom_whodd_cluster_pairs (
        master_id,
        revision,
        linked_master_id,
        linked_revision,
        entity_id
    );

alter table halodb.gom_whodd_cluster_pairs
    add constraint gom_whodd_cluster_pairs_pk
        primary key ( master_id,
                      revision,
                      linked_master_id,
                      linked_revision,
                      entity_id )
            using index halodb.idx_gom_whodd_cluster_pairs_pk enable;

