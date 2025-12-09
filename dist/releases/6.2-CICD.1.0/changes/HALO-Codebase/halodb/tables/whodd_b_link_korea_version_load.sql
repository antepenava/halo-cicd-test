-- liquibase formatted sql
-- changeset HALODB:1764329722278 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_link_korea_version_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_link_korea_version_load.sql:null:bf8ba70170eef77b8c07be3a308bfdb23e332370:create

create table halodb.whodd_b_link_korea_version_load (
    version            varchar2(60 char),
    short_version      varchar2(20 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ),
    last_modified_date timestamp(6) default current_timestamp
);

