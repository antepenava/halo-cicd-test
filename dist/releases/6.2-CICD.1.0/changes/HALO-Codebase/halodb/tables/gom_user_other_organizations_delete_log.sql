-- liquibase formatted sql
-- changeset HALODB:1764329673737 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_user_other_organizations_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_user_other_organizations_delete_log.sql:null:ce0d549a4ea0c0ef42df9d43ba4b67cea6bb67a4:create

create table halodb.gom_user_other_organizations_delete_log (
    deleted_rowid                   varchar2(20 char),
    deleted_by                      varchar2(60 char),
    session_id                      varchar2(20 char),
    deleted_timestamp               timestamp(6),
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_user_other_organizations_id number not null enable,
    pk                              number default ( halo.seq_gom_user_other_organizations_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_user_other_organizations_delete_log
    add constraint gom_user_other_organizations_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

