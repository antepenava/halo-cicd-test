-- liquibase formatted sql
-- changeset HALO:1764329085063 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_tbr_icsr_drug_misspellings.sql
-- sqlcl_snapshot src/database/halo/views/vw_tbr_icsr_drug_misspellings.sql:null:cf88c4c2dd13eff8758d0247f5ab31f49838ce55:create

create or replace force editionable view halo.vw_tbr_icsr_drug_misspellings (
    mpd_pi_misspelling_id,
    misspelling_name,
    standard_name,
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
        m.mpd_pi_misspelling_id,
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
        m.mpd_st_source_id,
        count(1) as count_maps_using,
        nvl(
            sum(count_instances),
            0
        )        as count_instances_using,
        nvl(
            sum(count_icsrs),
            0
        )        as count_icsrs
    from
        halo.mpd_pi_misspelling m
        left join halo.map_reported_term  mrt on mrt.reported_drug_name = m.misspelling_name --AND MRT.STAGE_CODED = 5
    group by
        m.mpd_pi_misspelling_id,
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

