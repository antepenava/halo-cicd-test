-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329990052 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_pi_inspecific_term.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_pi_inspecific_term.sql:null:8f842db6a027bfd2d163da28f24b34442603dfb7:create

create or replace force editionable view interface_datamart.vw_mpd_pi_inspecific_term (
    mpd_pi_inspecific_term_id,
    mpd_st_source_id,
    owner_org_id,
    product_type_id,
    mpd_pi_id,
    inspecific_term,
    created_date,
    created_by,
    nullified_date,
    nullified_by,
    sender_local_code,
    comment_term,
    suppress_coding_flag,
    halo_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_pi_inspecific_term_id,
        src.mpd_st_source_id,
        src.owner_org_id,
        src.product_type_id,
        src.mpd_pi_id,
        src.inspecific_term,
        src.created_date,
        src.created_by,
        src.nullified_date,
        src.nullified_by,
        src.sender_local_code,
        src.comment_term,
        src.suppress_coding_flag,
        src.halo_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_pi_inspecific_term src;

