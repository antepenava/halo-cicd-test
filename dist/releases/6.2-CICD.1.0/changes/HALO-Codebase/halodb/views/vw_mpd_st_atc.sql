-- liquibase formatted sql
-- changeset HALODB:1764329936632 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_st_atc.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_st_atc.sql:null:ea5d128e9889e0e0974b1dfbc1c1aa17c8c15d32:create

create or replace force editionable view halodb.vw_mpd_st_atc (
    term_type_id,
    atc_code,
    atc_level,
    atc_code_desc,
    version_date,
    owner_org_id,
    comment_atccode,
    created_date,
    created_by,
    replaced_date,
    nullified_date,
    deprecated_flag,
    sender_local_code,
    nullified_by,
    mpd_st_atc_id,
    mpd_st_source_id,
    replaced_by,
    parent_mpd_st_atc_id,
    last_modified_date,
    api_modified_date,
    api_last_modified_date
) as
    select
        src.term_type_id,
        src.atc_code,
        src.atc_level,
        src.atc_code_desc,
        src.version_date,
        src.owner_org_id,
        src.comment_atccode,
        src.created_date,
        src.created_by,
        src.replaced_date,
        src.nullified_date,
        src.deprecated_flag,
        src.sender_local_code,
        src.nullified_by,
        src.mpd_st_atc_id,
        src.mpd_st_source_id,
        src.replaced_by,
        src.parent_mpd_st_atc_id,
        src.last_modified_date,
        src.api_modified_date,
        src.api_last_modified_date
    from
        halodb.mpd_st_atc src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

