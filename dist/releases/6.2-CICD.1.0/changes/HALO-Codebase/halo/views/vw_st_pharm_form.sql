-- liquibase formatted sql
-- changeset HALO:1764329084967 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_st_pharm_form.sql
-- sqlcl_snapshot src/database/halo/views/vw_st_pharm_form.sql:null:408e03908a7f170bfaab7e05754396dd0b9f6e2f:create

create or replace force editionable view halo.vw_st_pharm_form (
    mpd_st_pharm_form_id,
    halo_code,
    term_type_id,
    mpd_st_source_id,
    halo_code_source,
    source_name,
    source_name_slc,
    parent_st_pharm_form_id,
    pharm_form_name,
    sender_local_code
) as
    select
        lk.mpd_st_pharm_form_id,
        lk.halo_code,
        lk.term_type_id,
        lk.mpd_st_source_id,
        src.halo_code         halo_code_source,
        src.source_name,
        src.sender_local_code source_name_slc,
        lk.parent_st_pharm_form_id,
        lk.pharm_form_name,
        lk.sender_local_code
    from
        halo.mpd_st_pharm_form lk
        left join halo.mpd_st_source     src on lk.mpd_st_source_id = src.mpd_st_source_id
    where
        lk.replaced_date is null
        and lk.nullified_date is null
    order by
        upper(pharm_form_name);

