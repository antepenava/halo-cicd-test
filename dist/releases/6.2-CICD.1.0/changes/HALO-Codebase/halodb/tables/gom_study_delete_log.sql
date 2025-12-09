-- liquibase formatted sql
-- changeset HALODB:1764329672156 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_study_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_study_delete_log.sql:null:8bd0e484898958ede3713bd9a4e33de5f07a5ce7:create

create table halodb.gom_study_delete_log (
    gom_study_id      number not null enable,
    deleted_rowid     varchar2(20 char) not null enable,
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                number default ( halo.seq_gom_study_delete_log_pk.nextval ) not null enable
);

alter table halodb.gom_study_delete_log
    add constraint gom_study_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

