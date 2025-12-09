-- liquibase formatted sql
-- changeset HALO:1764329074464 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_submission_compliance.sql
-- sqlcl_snapshot src/database/halo/views/view_submission_compliance.sql:null:912ce351230c40ab0262700f4564397bcf3d1f93:create

create or replace force editionable view halo.view_submission_compliance (
    crossref_id,
    master_id,
    master_revision,
    type,
    period,
    "ICSR COUNT",
    "TIMELY COUNT",
    "LATE COUNT"
) as
    select
        cx.crossref_id,
        cx.master_id,
        cx.master_revision,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 13
                and lv_numval1 = cx.custom_1
        )           as type,
        cx.custom_2 as period,
        cx.custom_3 as "ICSR COUNT",
        cx.custom_5 as "TIMELY COUNT",
        cx.custom_4 as "LATE COUNT"
    from
             gom_process_crossref cx
        join gom_process_master gm on gm.master_id = cx.master_id
                                      and gm.revision = cx.master_revision
                                      and nvl(gm.master_deactivated, 0) = 0
                                      and master_wf_id = 1621;

