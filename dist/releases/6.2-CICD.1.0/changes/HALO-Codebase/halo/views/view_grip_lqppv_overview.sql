-- liquibase formatted sql
-- changeset HALO:1764329056007 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_grip_lqppv_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_grip_lqppv_overview.sql:null:16e4fe0065a0777e02c14e5548640a42224ac3a8:create

create or replace force editionable view halo.view_grip_lqppv_overview (
    record_id,
    open_record_in_new_window,
    territory,
    qualified_person_required,
    qualified_person_required_location,
    requirement_text_in_english,
    notes
) as
    select
        rule_master.master_id record_id,
        null                  as open_record_in_new_window,
        terr.territory        territory,
        decode(rule.child_num_17, 1, 'Yes', 2, 'No',
               null)          as qualified_person_required,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 29
                and lv_numval1 = rule.child_num_19
        )                     as qualified_person_required_location,
        rule.child_char4000_2 requirement_text_in_english,
        rule.child_char4000_3 notes
    from
             gom_process_master rule_master
        join gom_process_child              rule on rule_master.master_id = rule.child_id
                                       and rule_master.revision = rule.child_revision
                                       and rule.page_id = 72
        left join gom_process_master_x_territory gt on gt.gxt_master_id = rule_master.master_id
                                                       and gt.gxt_revision = rule_master.revision
        left join view_territories               terr on terr.territory_id = gt.gxt_territory_id
    where
            rule_master.master_wf_id = 521
        and rule_master.revision = rule.child_revision
        and nvl(rule_master.master_deactivated, 0) = 0
        and rule_master.current_revision = 1
        and ( nvl(
            v('P1027_SHOW_ALL'),
            0
        ) = 1
              or ( ( v('P1027_COUNTRY_FILTER') is null
                     or territory in (
            select
                regexp_substr(
                    v('P1027_COUNTRY_FILTER'),
                    '[^:]+',
                    1,
                    level
                ) r
            from
                dual
            connect by
                regexp_substr(
                    v('P1027_COUNTRY_FILTER'),
                    '[^:]+',
                    1,
                    level
                ) is not null
        ) ) ) );

