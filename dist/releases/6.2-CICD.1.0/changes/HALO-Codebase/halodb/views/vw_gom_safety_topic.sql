-- liquibase formatted sql
-- changeset HALODB:1764329906553 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_safety_topic.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_safety_topic.sql:null:97b7a1212a54b7d1aa3b2289de9d7a90ec996d71:create

create or replace force editionable view halodb.vw_gom_safety_topic (
    topic_id,
    master_id,
    revision,
    safety_topic_name,
    incoming_version,
    gender,
    age_group,
    age_min,
    age_max,
    age_unit,
    user_soc,
    adr_confirmed,
    crscomment,
    rk_dspp,
    rk_psur,
    rk_rmp,
    rk_ib,
    rk_cds,
    rk_umc,
    rk_smpc,
    rk_uspi,
    rk_dsur,
    rk_mi,
    rk_os,
    created_date,
    rk_jppi,
    rk_other1,
    rk_other2,
    domain_name,
    additional_instructions,
    last_modified_date,
    entity_id
) as
    select
        src.topic_id,
        src.master_id,
        src.revision,
        src.safety_topic_name,
        src.incoming_version,
        src.gender,
        src.age_group,
        src.age_min,
        src.age_max,
        src.age_unit,
        src.user_soc,
        src.adr_confirmed,
        src.crscomment,
        src.rk_dspp,
        src.rk_psur,
        src.rk_rmp,
        src.rk_ib,
        src.rk_cds,
        src.rk_umc,
        src.rk_smpc,
        src.rk_uspi,
        src.rk_dsur,
        src.rk_mi,
        src.rk_os,
        src.created_date,
        src.rk_jppi,
        src.rk_other1,
        src.rk_other2,
        src.domain_name,
        src.additional_instructions,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_safety_topic src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

