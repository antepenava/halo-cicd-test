-- liquibase formatted sql
-- changeset HALODB:1764329676563 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_whodd_cluster_members.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_whodd_cluster_members.sql:null:5a62186bedb5263d47baeae12af08ef96411ac7b:create

create table halodb.gom_whodd_cluster_members (
    gom_whodd_cluster_member_id number(10, 0) default ( halo.seq_gom_whodd_cluster_members_pk.nextval ) not null enable,
    gom_whodd_cluster_id        number(10, 0) not null enable,
    term_collection_id          number(10, 0) not null enable,
    term_collection_revision    number(5, 0) not null enable,
    temporary_ind               number(1, 0) default 0,
    last_modified_date          timestamp(6) default current_timestamp not null enable,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_gom_whodd_cluster_member_id_pk on
    halodb.gom_whodd_cluster_members (
        gom_whodd_cluster_member_id
    );

alter table halodb.gom_whodd_cluster_members
    add constraint gom_whodd_cluster_member_id_pk
        primary key ( gom_whodd_cluster_member_id )
            using index halodb.idx_gom_whodd_cluster_member_id_pk enable;

