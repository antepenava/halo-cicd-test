-- liquibase formatted sql
-- changeset HALODB:1764329888321 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_collection_prd_last_approved_revision.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_collection_prd_last_approved_revision.sql:null:13c3862a1d20516793cb561145409ec54a316a38:create

create or replace force editionable view halodb.vw_gom_collection_prd_last_approved_revision (
    master_id,
    language_code,
    whodd_version,
    latest_revision,
    last_modified_date,
    entity_id
) as
    select
        src.master_id,
        src.language_code,
        src.whodd_version,
        src.latest_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_collection_prd_last_approved_revision src
    where
        ( ( src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID') )
          or ( src.entity_id = 1 ) );

