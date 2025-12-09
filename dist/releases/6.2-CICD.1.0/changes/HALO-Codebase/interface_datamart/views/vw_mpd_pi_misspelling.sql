-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329990441 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_pi_misspelling.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_pi_misspelling.sql:null:1519857498debd3689545c18e689511391250520:create

create or replace force editionable view interface_datamart.vw_mpd_pi_misspelling (
    mpd_pi_misspelling_id,
    owner_org_id,
    mpd_st_source_id,
    misspelling_name,
    created_date,
    created_by,
    nullified_date,
    nullified_by,
    sender_local_code,
    standard_name,
    updated_date,
    updated_by,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_pi_misspelling_id,
        src.owner_org_id,
        src.mpd_st_source_id,
        src.misspelling_name,
        src.created_date,
        src.created_by,
        src.nullified_date,
        src.nullified_by,
        src.sender_local_code,
        src.standard_name,
        src.updated_date,
        src.updated_by,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_pi_misspelling src;

