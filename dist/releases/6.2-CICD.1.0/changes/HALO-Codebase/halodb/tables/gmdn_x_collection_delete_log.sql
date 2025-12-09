-- liquibase formatted sql
-- changeset HALODB:1764329642553 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_x_collection_delete_log.sql:null:03fbd3ed95c98641e271d9020f621835ab694aa5:create

create table halodb.gmdn_x_collection_delete_log (
    deleted_rowid        varchar2(20 char),
    deleted_by           varchar2(60 char),
    session_id           varchar2(20 char),
    deleted_timestamp    timestamp(6),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                   number default ( halo.seq_gmdn_x_collection_delete_log_pk.nextval ) not null enable,
    gmdn_x_collection_id number not null enable
)
    parallel;

alter table halodb.gmdn_x_collection_delete_log
    add constraint gmdn_x_collection_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

