-- liquibase formatted sql
-- changeset HALO:1764329076257 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_wf_tasks.sql
-- sqlcl_snapshot src/database/halo/views/view_wf_tasks.sql:null:9e5609ce496f7db6eb7cf54ea72d2f92e1389f34:create

create or replace force editionable view halo.view_wf_tasks (
    lv_charval1,
    lv_charval2,
    lv_charval3,
    lv_charval4,
    lv_numval1,
    task_type,
    wf_task_id,
    "ORDER",
    page_id,
    wf_id,
    is_form,
    lv_limit_to_group
) as
    select
        lv.lv_charval1,
        lv.lv_charval2,
        lv.lv_charval3,
        lv.lv_charval4,
        lv.lv_numval1,
        ga.wf_task_action_type,
        ga.wf_task_id,
        ga.wf_task_action_sortorder,
        lv.lv_numval3,
        gt.wf_id,
        nvl(lv.lv_numval2, 0),
        lv_limit_to_group
    from
             gom_lv lv
        join gom_wf_task_actions ga on ga.wf_task_action_id = lv.lv_numval1
        join gom_wf_tasks        gt on gt.wf_task_id = ga.wf_task_id
    where
            lv.lv_refid = 9
        and nvl(wf_task_disabled, 0) = 0;

