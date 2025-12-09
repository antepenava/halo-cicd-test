-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329963718 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_med_concepts.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_med_concepts.sql:null:767bcf1dae4304601b27ab2ba87358a7f864b84f:create

create or replace force editionable view interface_datamart.vw_gom_med_concepts (
    gom_med_concepts_id,
    term_id,
    master_id,
    revision,
    term,
    term_scope,
    meddra_version,
    term_level,
    source_system_ref,
    is_ae,
    mq_version,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.gom_med_concepts_id,
   --SRC.MED_CONCEPT_ID,
        src.term_id,
        src.master_id,
        src.revision,
        src.term,
        src.term_scope,
        src.meddra_version,
        src.term_level,
        src.source_system_ref,
        src.is_ae,
        src.mq_version,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_med_concepts src;

