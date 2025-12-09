-- liquibase formatted sql
-- changeset HALO:1764329056903 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_list_value_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_list_value_overview.sql:null:9bcdc3c7a130026a492f32dbc4273ef35df95e40:create

create or replace force editionable view halo.view_list_value_overview (
    id,
    lv_refid,
    lv_numval1,
    lv_charval1,
    list,
    factory
) as
    select
        gom_lv.lv_id                        as id,
        gom_lv.lv_refid                     as lv_refid,
        gom_lv.lv_numval1                   as lv_numval1,
        gom_lv.lv_charval1                  as lv_charval1,
        listname.lv_charval1                as list,
        decode(lv_is_factory, 1, 'Yes', '') as factory
    from
        gom_lv
        left join (
            select
                lv_charval1,
                lv_numval1
            from
                gom_lv
            where
                lv_refid = 15
        ) listname on listname.lv_numval1 = gom_lv.lv_refid;

