-- liquibase formatted sql
-- changeset HALODB:1764329931743 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_trend.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_trend.sql:null:10e7aeb913fc64062fbaf41bc44041f8b4c2c5e6:create

create or replace force editionable view halodb.vw_mir_trend (
    mir_trend_id,
    master_id,
    revision,
    identified_date,
    desc_narrative,
    analysis_time_period,
    est_trigger_level,
    subm_individually_flag,
    subm_to_ncas_details,
    created_date,
    last_modified_date
) as
    select
        src.mir_trend_id,
        src.master_id,
        src.revision,
        src.identified_date,
        src.desc_narrative,
        src.analysis_time_period,
        src.est_trigger_level,
        src.subm_individually_flag,
        src.subm_to_ncas_details,
        src.created_date,
        src.last_modified_date
    from
        halodb.mir_trend src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

