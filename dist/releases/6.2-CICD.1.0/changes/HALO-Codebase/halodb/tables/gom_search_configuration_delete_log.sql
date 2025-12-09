-- liquibase formatted sql
-- changeset HALODB:1764329671915 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_search_configuration_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_search_configuration_delete_log.sql:null:59c7b49e04b092c35d791cf0e412b63e337f050b:create

create table halodb.gom_search_configuration_delete_log (
    deleted_rowid               varchar2(20 char),
    deleted_by                  varchar2(60 char),
    session_id                  varchar2(20 char),
    deleted_timestamp           timestamp(6),
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                          number default ( halo.seq_gom_search_configuration_delete_log_pk.nextval ) not null enable,
    gom_search_configuration_id number
)
    parallel;

alter table halodb.gom_search_configuration_delete_log
    add constraint gom_search_configuration_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

