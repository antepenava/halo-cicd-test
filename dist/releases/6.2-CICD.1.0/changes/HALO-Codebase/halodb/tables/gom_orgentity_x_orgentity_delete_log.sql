-- liquibase formatted sql
-- changeset HALODB:1764329665687 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_orgentity_x_orgentity_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_orgentity_x_orgentity_delete_log.sql:null:5a72456068371be1927528628fe17cca44acc347:create

create table halodb.gom_orgentity_x_orgentity_delete_log (
    deleted_rowid                varchar2(20 char),
    deleted_by                   varchar2(60 char),
    session_id                   varchar2(20 char),
    deleted_timestamp            timestamp(6),
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                           number default ( halo.seq_gom_orgentity_x_orgentity_delete_log_pk.nextval ) not null enable,
    gom_orgentity_x_orgentity_id number
)
    parallel;

alter table halodb.gom_orgentity_x_orgentity_delete_log
    add constraint gom_orgentity_x_orgentity_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

