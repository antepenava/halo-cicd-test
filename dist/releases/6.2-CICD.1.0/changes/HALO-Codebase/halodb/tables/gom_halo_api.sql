-- liquibase formatted sql
-- changeset HALODB:1764329661777 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_halo_api.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_halo_api.sql:null:aaae5d553de047605d6e5e193d44c3bd8d2e723c:create

create table halodb.gom_halo_api (
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    api_module         varchar2(500 char),
    api_group          varchar2(500 char),
    api_endpoint       varchar2(256 char),
    api_method         varchar2(60 char) default 'POST',
    mastered           number,
    enabled            number default 0,
    source_code        clob,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    gom_halo_api_id    number default ( halo.seq_gom_halo_api_pk.nextval ) not null enable
)
    parallel;

