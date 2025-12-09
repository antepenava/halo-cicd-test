-- liquibase formatted sql
-- changeset HALO:1764329065786 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_42_calculations.sql
-- sqlcl_snapshot src/database/halo/views/view_page_42_calculations.sql:null:9d832e0aa23ab1d066babebeac44ce1395d5eea6:create

create or replace force editionable view halo.view_page_42_calculations (
    master_id,
    revision,
    "Open CAPAs",
    "Total CAPAs"
) as
    select
        gm.master_id,
        gm.revision,
        (
            select
                count(1)
            from
                     gom_process_master gm
                join gom_process_child gc on gm.master_id = gc.child_id
                                             and gc.child_revision = gm.revision
                                             and nvl(gm.master_deactivated, 0) = 0
                                             and gm.current_revision = 1
                                             and gc.page_id = 111
                                             and gm.master_wf_id = 741
                                             and gc.child_char255_15 = gom_process_child.child_char255_2
                                             and nvl(child_num_3, 0) in ( 0, 1, 2, 3 ) -- Open / non-completed actions from code list SELECT LV_CHARVAL1 AS LVVALUE, LV_NUMVAL1 AS LVNUMBER FROM GOM_lv WHERE LV_REFID = 525 
                                             and gc.child_date_2 is null
        ) "Open CAPAs",
        (
            select
                count(1)
            from
                     gom_process_master gm
                join gom_process_child gc on gm.master_id = gc.child_id
                                             and gc.child_revision = gm.revision
                                             and nvl(gm.master_deactivated, 0) = 0
                                             and gm.current_revision = 1
                                             and gc.page_id = 111
                                             and gm.master_wf_id = 741
                                             and gc.child_char255_15 = gom_process_child.child_char255_2
        ) "Total CAPAs"
    from
             gom_process_master gm
        join gom_process_child on gm.master_id = child_id
                                  and child_revision = gm.revision
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0
        and page_id = 42
        and gm.master_wf_id = 301;

