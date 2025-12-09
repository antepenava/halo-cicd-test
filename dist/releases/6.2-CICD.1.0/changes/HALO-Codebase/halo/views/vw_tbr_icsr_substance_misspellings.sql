-- liquibase formatted sql
-- changeset HALO:1764329085353 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_tbr_icsr_substance_misspellings.sql
-- sqlcl_snapshot src/database/halo/views/vw_tbr_icsr_substance_misspellings.sql:null:ecedd631b30002ae14fa32915dd9c649af38ce97:create

create or replace force editionable view halo.vw_tbr_icsr_substance_misspellings (
    mpd_substance_name_misspelling_id,
    misspelling_name,
    target_term,
    owner_org_id,
    created_date,
    created_by,
    updated_date,
    updated_by,
    nullified_date,
    nullified_by,
    sender_local_code,
    mpd_st_source_id,
    count_maps_using,
    count_instances_using,
    count_icsrs
) as
    select
        m.mpd_substance_name_misspelling_id,
        m.misspelling_name,
        m.standard_name                                target_term,
        m.owner_org_id,
        m.created_date,
        m.created_by,
        m.updated_date,
        m.updated_by,
        m.nullified_date,
        m.nullified_by,
        m.sender_local_code,
        m.mpd_st_source_id,
        count(distinct mrt.map_icsr_substance_term_id) as count_maps_using,
        nvl(
            sum(count_instances),
            0
        )                                              as count_instances_using,
        nvl(
            sum(count_icsrs),
            0
        )                                              as count_icsrs
    from
        halo.mpd_substance_name_misspelling m
        left join halo.map_icsr_substance_term        mrt on mrt.reported_substance_name = m.misspelling_name  -- AND MRT.STAGE_CODED = 4
    group by
        m.mpd_substance_name_misspelling_id,
        m.misspelling_name,
        m.standard_name,
        m.owner_org_id,
        m.created_date,
        m.created_by,
        m.updated_date,
        m.updated_by,
        m.nullified_date,
        m.nullified_by,
        m.sender_local_code,
        m.mpd_st_source_id
    order by
        m.standard_name,
        m.misspelling_name;

