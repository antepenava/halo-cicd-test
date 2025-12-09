-- liquibase formatted sql
-- changeset HALODB:1764329662281 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_lit_search_results.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_lit_search_results.sql:null:bcb5a05fb1a9258a33315d2f89dc89abc569303a:create

create table halodb.gom_lit_search_results (
    id        number default halo.gom_lit_search_results_seq.nextval,
    created   timestamp(6) default current_timestamp,
    updated   timestamp(6),
    master_id number,
    entity_id number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    status    varchar2(200 byte),
    payload   clob not null enable
)
    parallel;

create unique index halodb.gom_lit_search_results_pk on
    halodb.gom_lit_search_results (
        id
    );

alter table halodb.gom_lit_search_results
    add constraint gom_lit_search_results_id_nn check ( id is not null ) enable;

alter table halodb.gom_lit_search_results
    add constraint gom_lit_search_results_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_lit_search_results
    add constraint gom_lit_search_results_pk
        primary key ( id )
            using index halodb.gom_lit_search_results_pk enable;

