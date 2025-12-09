-- liquibase formatted sql
-- changeset HALODB:1764329901735 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_master_metadata.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_master_metadata.sql:null:f1e8add968439a40118df189b85512b411f3f40f:create

create or replace force editionable view halodb.vw_gom_master_metadata (
    id,
    master_id,
    create_time,
    dataelement_id,
    dataelement_name,
    score,
    score_type,
    score_type_decode,
    verified_state,
    verified_by_user,
    reason_description,
    reason_id,
    master_revision,
    verified_lastchanged_time,
    seq1,
    seq2,
    seq3,
    dataelement_value,
    confidence_score,
    dataelement_value_override,
    parent_id,
    halo_pk_id,
    halo_parent_pk_id,
    last_modified_date,
    source_rowid,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.create_time,
        src.dataelement_id,
        src.dataelement_name,
        src.score,
        src.score_type,
        nvl2(score_type,
             decode(score_type, 1, 'Confidence', 2, 'Quality',
                    3, 'Extension', 5, 'Warning', 'Other: ' || score_type),
             null)                                               as score_type_decode,
        src.verified_state,
        src.verified_by_user,
        src.reason_description,
        src.reason_id,
        src.master_revision,
        src.verified_lastchanged_time,
        src.seq1,
        src.seq2,
        src.seq3,
        src.dataelement_value,
        src.confidence_score,
        src.dataelement_value_override,
        src.parent_id,
        src.halo_pk_id,
        src.halo_parent_pk_id,
        coalesce(src.verified_lastchanged_time, src.create_time) last_modified_date,
        src.rowid                                                as source_rowid,
        src.entity_id
    from
        halodb.gom_master_metadata src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

