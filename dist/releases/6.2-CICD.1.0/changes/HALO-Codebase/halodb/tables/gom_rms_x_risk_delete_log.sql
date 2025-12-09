-- liquibase formatted sql
-- changeset HALODB:1764329670957 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_rms_x_risk_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_rms_x_risk_delete_log.sql:null:b39abdf62def40ba25ec2ce8752f867740fb1408:create

create table halodb.gom_rms_x_risk_delete_log (
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                number default ( halo.seq_gom_rms_x_risk_delete_log_pk.nextval ) not null enable,
    gom_rms_x_risk_id number not null enable
)
    parallel;

alter table halodb.gom_rms_x_risk_delete_log
    add constraint gom_rms_x_risk_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

