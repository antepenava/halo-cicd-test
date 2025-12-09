-- liquibase formatted sql
-- changeset HALODB:1764329642653 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdnct_x_collection.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdnct_x_collection.sql:null:5e2799a0feffb90c0244d4945dcc1b327cf5d240:create

create table halodb.gmdnct_x_collection (
    collection_id       number,
    collection_revision number,
    gmdn_ct_code        varchar2(10 byte),
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

