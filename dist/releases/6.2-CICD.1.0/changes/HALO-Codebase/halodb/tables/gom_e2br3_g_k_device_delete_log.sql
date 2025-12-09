-- liquibase formatted sql
-- changeset HALODB:1764329659889 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_g_k_device_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_g_k_device_delete_log.sql:null:d7fb6d6872ab265a81863b586d1f67d19f11cc69:create

create table halodb.gom_e2br3_g_k_device_delete_log (
    gom_e2br3_g_k_device_id number not null enable,
    deleted_rowid           varchar2(20 char),
    deleted_by              varchar2(60 char),
    session_id              varchar2(20 char),
    deleted_timestamp       timestamp(6),
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                      number default ( halo.seq_gom_e2br3_g_k_device_delete_log_pk.nextval ) not null enable
);

alter table halodb.gom_e2br3_g_k_device_delete_log
    add constraint gom_e2br3_g_k_device_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

