-- liquibase formatted sql
-- changeset HALO:1764329022535 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\tabular_report_list.sql
-- sqlcl_snapshot src/database/halo/views/tabular_report_list.sql:null:a7bf12876337fd849c258041c5eff1402c58a1fb:create

create or replace force editionable view halo.tabular_report_list (
    label,
    target,
    image,
    recid,
    process
) as
    select
        labelvalue  label,
        targetvalue target,
        image,
        recid,
        process
    from
        (
            select
                gl.lv_numval1                recid,
                0                            process,
                gl.lv_charval1               labelvalue,
                null                         targetvalue,
                'fa-folder-o fam-is-success' image
            from
                gom_lv gl
            where
                    gl.lv_refid = 14
                and (
                    select
                        count(1)
                    from
                        gom_lv sub
                    where
                            sub.lv_refid = 6
                        and sub.lv_numval1 = 15
                        and sub.lv_limit_to_process = gl.lv_numval1
                ) > 0
            union all
            select
                menuitem.lv_id       recid,
                proc.lv_numval1      process,
                menuitem.lv_charval1 as labelvalue,
                menuitem.lv_charval2 as targetvalue,
                menuitem.lv_charval3 as image
            from
                gom_lv menuitem
                left join gom_lv proc on proc.lv_refid = 14
                                         and proc.lv_numval1 = menuitem.lv_limit_to_process
            where
                    menuitem.lv_refid = 6
                and menuitem.lv_numval1 = 15
                and gom_process_territory_access(
                    p_process_id    => menuitem.lv_limit_to_process,
                    p_user_login_id => v('APP_USER')
                ) = 1
        );

