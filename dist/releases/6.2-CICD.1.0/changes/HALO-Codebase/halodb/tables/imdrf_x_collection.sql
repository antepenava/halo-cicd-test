-- liquibase formatted sql
-- changeset HALODB:1764329685397 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\imdrf_x_collection.sql
-- sqlcl_snapshot src/database/halodb/tables/imdrf_x_collection.sql:null:529b7853d38d90899eaa1ef75b2d2afd1d058dfc:create

create table halodb.imdrf_x_collection (
    collection_id       number,
    imdrf_l1_code       varchar2(10 byte),
    imdrf_l2_code       varchar2(10 byte),
    imdrf_l3_code       varchar2(10 byte),
    collection_revision number,
    imdrf_l1_name       varchar2(255 char),
    imdrf_l2_name       varchar2(255 char),
    imdrf_l3_name       varchar2(255 char),
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    selection_type      varchar2(1 byte),
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

