-- liquibase formatted sql
-- changeset HALODB:1764329935028 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_pi_inspecific_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_pi_inspecific_term.sql:null:7ade5723ac5c95d6543b99586250966a234d8002:create

create or replace force editionable view halodb.vw_mpd_pi_inspecific_term (
    mpd_pi_inspecific_term_id,
    mpd_st_source_id,
    inspecific_term,
    owner_org_id,
    created_date,
    created_by,
    nullified_date,
    nullified_by,
    sender_local_code,
    comment_term,
    last_modified_date,
    product_type_id,
    suppress_coding_flag,
    mpd_pi_id,
    halo_code
) as
    select
        src.mpd_pi_inspecific_term_id,
        src.mpd_st_source_id,
        src.inspecific_term,
        src.owner_org_id,
        src.created_date,
        src.created_by,
        src.nullified_date,
        src.nullified_by,
        src.sender_local_code,
        src.comment_term,
        src.last_modified_date,
        src.product_type_id,
        src.suppress_coding_flag,
        src.mpd_pi_id,
        src.halo_code
    from
        halodb.mpd_pi_inspecific_term src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

