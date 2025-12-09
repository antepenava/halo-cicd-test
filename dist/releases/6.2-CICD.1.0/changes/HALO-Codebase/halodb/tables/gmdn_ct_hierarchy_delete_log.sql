-- liquibase formatted sql
-- changeset HALODB:1764329641617 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_ct_hierarchy_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_ct_hierarchy_delete_log.sql:null:dc5fcdbc68d260c682cc1929b05ea720de574a89:create

create table halodb.gmdn_ct_hierarchy_delete_log (
    deleted_rowid        varchar2(20 char),
    deleted_by           varchar2(60 char),
    session_id           varchar2(20 char),
    deleted_timestamp    timestamp(6),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                   number default ( halo.seq_gmdn_ct_hierarchy_delete_log_pk.nextval ) not null enable,
    gmdn_ct_hierarchy_id number
)
    parallel;

alter table halodb.gmdn_ct_hierarchy_delete_log
    add constraint gmdn_ct_hierarchy_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

