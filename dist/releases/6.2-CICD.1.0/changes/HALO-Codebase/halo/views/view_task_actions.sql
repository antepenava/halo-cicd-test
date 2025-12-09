-- liquibase formatted sql
-- changeset HALO:1764329075363 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_task_actions.sql
-- sqlcl_snapshot src/database/halo/views/view_task_actions.sql:null:2f00333b39f0060b2d92add1e3a41e220ab46198:create

create or replace force editionable view halo.view_task_actions (
    action,
    action_id,
    url,
    page_id,
    is_form
) as
    select
        lv_charval1                        action,
        lv_numval1                         id,
        lv_charval2                        url,
        lv_numval3                         page_id,
        decode(lv_numval2, 1, 'Yes', 'No') is_form
    from
        gom_lv
    where
        lv_refid = 9
    order by
        lv_charval1 asc;

