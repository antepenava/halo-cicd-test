-- liquibase formatted sql
-- changeset HALODB:1764329641482 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_ct_hierarchy.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_ct_hierarchy.sql:null:483f42bf1461abcdd8ec12f222d2345f347c548b:create

create table halodb.gmdn_ct_hierarchy (
    gmdn_id              number default null not null enable,
    gmdn_ct_code         varchar2(60 char),
    gmdn_parent_id       number,
    gmdn_level           number,
    gmdn_name            varchar2(200 char),
    gmdn_definition      varchar2(2000 char),
    created_date         date default current_timestamp,
    nullified_date       date,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gmdn_ct_hierarchy_id number default halo.seq_gmdn_ct_hierarchy_pk.nextval not null enable
);

create unique index halodb.pk_gmdn_ct_hierarchy on
    halodb.gmdn_ct_hierarchy (
        gmdn_id
    );

alter table halodb.gmdn_ct_hierarchy
    add constraint pk_gmdn_ct_hierarchy
        primary key ( gmdn_id )
            using index halodb.pk_gmdn_ct_hierarchy enable;

