-- liquibase formatted sql
-- changeset HALODB:1764329898950 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_goals_performance.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_goals_performance.sql:null:d66d2fead3ffc6480dd410f7cd6b82f5f90740c8:create

create or replace force editionable view halodb.vw_gom_goals_performance (
    id,
    master_id,
    revision,
    goal_comments,
    perf_feb_notes,
    perf_jan_notes,
    perf_dec_notes,
    perf_nov_notes,
    perf_oct_notes,
    perf_may_notes,
    perf_jun_notes,
    perf_jul_notes,
    perf_aug_notes,
    perf_sep_notes,
    perf_mar_notes,
    perf_apr_notes,
    objectives_id,
    user_id,
    goal_id,
    entity_id
) as
    select
        id,
        master_id,
        revision,
        goal_comments,
        perf_feb_notes,
        perf_jan_notes,
        perf_dec_notes,
        perf_nov_notes,
        perf_oct_notes,
        perf_may_notes,
        perf_jun_notes,
        perf_jul_notes,
        perf_aug_notes,
        perf_sep_notes,
        perf_mar_notes,
        perf_apr_notes,
        objectives_id,
        user_id,
        goal_id,
        entity_id
    from
        halodb.gom_goals_performance
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

