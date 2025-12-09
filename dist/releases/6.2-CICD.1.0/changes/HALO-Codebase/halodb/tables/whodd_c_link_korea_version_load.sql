-- liquibase formatted sql
-- changeset HALODB:1764329725385 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_link_korea_version_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_link_korea_version_load.sql:null:2108c65e24ca42f1fcef3427b31db49a748e69e9:create

create table halodb.whodd_c_link_korea_version_load (
    version            varchar2(60 char),
    short_version      varchar2(20 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ),
    last_modified_date timestamp(6) default current_timestamp
);

