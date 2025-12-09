-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329963551 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_master_metadata.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_master_metadata.sql:null:324f65cd20621995befc3a7819d39411841dcf4d:create

create or replace force editionable view interface_datamart.vw_gom_master_metadata (
    gom_master_metadata_id,
    reason_id,
    parent_id,
    halo_pk_id,
    halo_parent_pk_id,
    master_id,
    master_revision,
    create_time,
    dataelement_id,
    dataelement_name,
    score,
    score_type,
    score_type_decode,
    verified_state,
    verified_by_user,
    reason_description,
    verified_lastchanged_time,
    seq1,
    seq2,
    seq3,
    dataelement_value,
    confidence_score,
    dataelement_value_override,
    last_modified_date,
    source_rowid
) as
    select
        src.id                                                   as gom_master_metadata_id,
        src.reason_id,
        src.parent_id,
        src.halo_pk_id,
        src.halo_parent_pk_id,
        src.master_id,
        src.master_revision,
        src.create_time,
        src.dataelement_id,
        src.dataelement_name,
        src.score,
        src.score_type,
        nvl2(src.score_type,
             decode(src.score_type, 1, 'Confidence', 2, 'Quality',
                    3, 'Extension', 'Other: ' || src.score_type),
             null)                                               as score_type_decode,
        src.verified_state,
        src.verified_by_user,
        src.reason_description,   -- CLOB
        src.verified_lastchanged_time,
        src.seq1,
        src.seq2,
        src.seq3,
        src.dataelement_value,   -- CLOB
        src.confidence_score,
        src.dataelement_value_override,
        coalesce(src.verified_lastchanged_time, src.create_time) as last_modified_date,
        src.rowid                                                as source_rowid
    from
        halodb.vw_gom_master_metadata src;

