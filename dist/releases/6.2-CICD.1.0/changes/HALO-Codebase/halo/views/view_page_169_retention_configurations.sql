-- liquibase formatted sql
-- changeset HALO:1764329064288 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_169_retention_configurations.sql
-- sqlcl_snapshot src/database/halo/views/view_page_169_retention_configurations.sql:null:ce54548e8320826817cb6e5c9c9ea90f346eb653:create

create or replace force editionable view halo.view_page_169_retention_configurations (
    master_id,
    revision,
    record_workflow,
    start_the_following_retention_workflow,
    retention_period_unit,
    retention_period,
    number_of_days_allowed_for_review
) as
    select
        gm.master_id as master_id,
        gm.revision  revision,
        (
            select
                wf_name
            from
                gom_wf
            where
                wf_id = child_num_1
        )            as record_workflow,
        (
            select
                wf_name
            from
                gom_wf
            where
                wf_id = child_num_2
        )            as start_the_following_retention_workflow,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 516
                and lv_charval1 = child_char255_1
        )            retention_period_unit,
        child_num_4  as retention_period,
        child_num_5  as number_of_days_allowed_for_review
    from
             gom_process_child
        join view_gom_process_master gm on gm.master_id = child_id
    where
        child_current_revision = 1;

