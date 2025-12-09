-- liquibase formatted sql
-- changeset HALODB:1764329642895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_activity_reg_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_activity_reg_delete_log.sql:null:af5d0d6c25a852721638b0147919864259adfd92:create

create table halodb.gom_activity_reg_delete_log (
    deleted_rowid       varchar2(20 char),
    deleted_by          varchar2(60 char),
    session_id          varchar2(20 char),
    deleted_timestamp   timestamp(6),
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_activity_reg_id number not null enable,
    pk                  number default ( halo.seq_gom_activity_reg_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_activity_reg_delete_log
    add constraint gom_activity_reg_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

