-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329992004 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_st_pharm_form.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_st_pharm_form.sql:null:534b614154494e7bb9d5e837996d2ab8d3fdaa03:create

create or replace force editionable view interface_datamart.vw_mpd_st_pharm_form (
    mpd_st_pharm_form_id,
    term_type_id,
    owner_org_id,
    mpd_st_source_id,
    parent_st_pharm_form_id,
    halo_code,
    pharm_form_name,
    version_date,
    comment_pharmform,
    created_date,
    created_by,
    replaced_by,
    replaced_date,
    nullified_date,
    nullified_by,
    deprecated_flag,
    sender_local_code,
    api_modified_date,
    api_last_modified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_st_pharm_form_id,
        src.term_type_id,
        src.owner_org_id,
        src.mpd_st_source_id,
        src.parent_st_pharm_form_id,
        src.halo_code,
        src.pharm_form_name,
        src.version_date,
        src.comment_pharmform,
        src.created_date,
        src.created_by,
        src.replaced_by,
        src.replaced_date,
        src.nullified_date,
        src.nullified_by,
        src.deprecated_flag,
        src.sender_local_code,
        src.api_modified_date,
        src.api_last_modified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_st_pharm_form src;

