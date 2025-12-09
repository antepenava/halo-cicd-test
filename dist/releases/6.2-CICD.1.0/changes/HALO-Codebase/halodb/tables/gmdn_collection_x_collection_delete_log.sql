-- liquibase formatted sql
-- changeset HALODB:1764329641152 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_collection_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_collection_x_collection_delete_log.sql:null:22ecd17cbb4586217a3040bd1769e4a881c1996e:create

create table halodb.gmdn_collection_x_collection_delete_log (
    deleted_rowid                   varchar2(20 char),
    deleted_by                      varchar2(60 char),
    session_id                      varchar2(20 char),
    deleted_timestamp               timestamp(6),
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                              number default ( halo.seq_gmdn_collection_x_collection_delete_log_pk.nextval ) not null enable,
    gmdn_collection_x_collection_id number not null enable
)
    parallel;

alter table halodb.gmdn_collection_x_collection_delete_log
    add constraint gmdn_collection_x_collection_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

