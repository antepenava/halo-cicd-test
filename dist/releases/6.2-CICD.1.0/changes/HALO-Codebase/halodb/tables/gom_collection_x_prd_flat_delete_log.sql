-- liquibase formatted sql
-- changeset HALODB:1764329645506 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_collection_x_prd_flat_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_collection_x_prd_flat_delete_log.sql:null:1f4afbc5568080f8fa5f7f541c2603e32cd22319:create

create table halodb.gom_collection_x_prd_flat_delete_log (
    pk                           number default ( halo.seq_gom_collection_x_prd_flat_delete_log_pk.nextval ) not null enable,
    gom_collection_x_prd_flat_id number not null enable,
    deleted_rowid                varchar2(20 char),
    deleted_by                   varchar2(60 char),
    session_id                   varchar2(20 char),
    deleted_timestamp            timestamp(6),
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.gom_collection_x_prd_flat_delete_log
    add constraint gom_collection_x_prd_flat_delete_log_rowid_nn check ( deleted_rowid is not null ) enable;

