-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329961730 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_goals_performance.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_goals_performance.sql:null:90d71d849a1ecbd240a9e2194362a3430f8f3489:create

create or replace force editionable view interface_datamart.vw_gom_goals_performance (
    id,
    goal_id,
    objectives_id,
    user_id,
    master_id,
    revision,
    goal_comments,
    perf_apr_notes,
    perf_aug_notes,
    perf_dec_notes,
    perf_feb_notes,
    perf_jan_notes,
    perf_jul_notes,
    perf_jun_notes,
    perf_mar_notes,
    perf_may_notes,
    perf_nov_notes,
    perf_oct_notes,
    perf_sep_notes,
    source_rowid
) as
    select
        src.id,
        src.goal_id,
        src.objectives_id,
        src.user_id,
        src.master_id,
        src.revision,
        src.goal_comments,
        src.perf_apr_notes,
        src.perf_aug_notes,
        src.perf_dec_notes,
        src.perf_feb_notes,
        src.perf_jan_notes,
        src.perf_jul_notes,
        src.perf_jun_notes,
        src.perf_mar_notes,
        src.perf_may_notes,
        src.perf_nov_notes,
        src.perf_oct_notes,
        src.perf_sep_notes,
        src.rowid as source_rowid
    from
        halodb.vw_gom_goals_performance src;

