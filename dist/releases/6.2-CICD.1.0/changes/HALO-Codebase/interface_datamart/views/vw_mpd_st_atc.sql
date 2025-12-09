-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329991685 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_st_atc.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_st_atc.sql:null:0b23f316d96eef7fcfa89863308656632e41a63e:create

create or replace force editionable view interface_datamart.vw_mpd_st_atc (
    mpd_st_atc_id,
    term_type_id,
    owner_org_id,
    mpd_st_source_id,
    parent_mpd_st_atc_id,
    atc_code,
    atc_level,
    atc_code_desc,
    version_date,
    comment_atccode,
    created_date,
    created_by,
    replaced_date,
    nullified_date,
    deprecated_flag,
    sender_local_code,
    nullified_by,
    replaced_by,
    api_modified_date,
    api_last_modified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_st_atc_id,
        src.term_type_id,
        src.owner_org_id,
        src.mpd_st_source_id,
        src.parent_mpd_st_atc_id,
        src.atc_code,
        src.atc_level,
        src.atc_code_desc,
        src.version_date,
        src.comment_atccode,
        src.created_date,
        src.created_by,
        src.replaced_date,
        src.nullified_date,
        src.deprecated_flag,
        src.sender_local_code,
        src.nullified_by,
        src.replaced_by,
        src.api_modified_date,
        src.api_last_modified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_st_atc src;

