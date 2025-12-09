-- liquibase formatted sql
-- changeset HALODB:1764329643743 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_agreements_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_agreements_delete_log.sql:null:663c2d6f0e7938fb4b6e9e6b856fabe3d3b75f4d:create

create table halodb.gom_agreements_delete_log (
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                number default ( halo.seq_gom_agreements_delete_log_pk.nextval ) not null enable,
    gom_agreements_id number not null enable
)
    parallel;

alter table halodb.gom_agreements_delete_log
    add constraint gom_agreements_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

