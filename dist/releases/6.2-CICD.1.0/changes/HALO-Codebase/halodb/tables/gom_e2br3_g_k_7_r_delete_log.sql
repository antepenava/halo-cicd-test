-- liquibase formatted sql
-- changeset HALODB:1764329659038 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_g_k_7_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_g_k_7_r_delete_log.sql:null:4ce5dfc1f1a6eb9b9ba9f0d20c390ac3af6591e8:create

create table halodb.gom_e2br3_g_k_7_r_delete_log (
    deleted_rowid        varchar2(20 char),
    deleted_by           varchar2(60 char),
    session_id           varchar2(20 char),
    deleted_timestamp    timestamp(6),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_e2br3_g_k_7_r_id number not null enable,
    pk                   number default ( halo.seq_gom_e2br3_g_k_7_r_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_e2br3_g_k_7_r_delete_log
    add constraint gom_e2br3_g_k_7_r_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

