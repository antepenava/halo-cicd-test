-- liquibase formatted sql
-- changeset HALODB:1764329672638 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_template_parameters_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_template_parameters_delete_log.sql:null:c99e8eeb19d6d5b3e78e8e5226d6d95f8962919a:create

create table halodb.gom_template_parameters_delete_log (
    deleted_rowid              varchar2(20 char),
    deleted_by                 varchar2(60 char),
    session_id                 varchar2(20 char),
    deleted_timestamp          timestamp(6),
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_template_parameters_id number not null enable,
    pk                         number default ( halo.seq_gom_template_parameters_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_template_parameters_delete_log
    add constraint gom_template_parameters_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

