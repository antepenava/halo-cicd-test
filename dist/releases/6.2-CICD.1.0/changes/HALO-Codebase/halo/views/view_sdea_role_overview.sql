-- liquibase formatted sql
-- changeset HALO:1764329074170 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_sdea_role_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_sdea_role_overview.sql:null:518f8fc0cdf19e571a8f461df22a3e06fb816f09:create

create or replace force editionable view halo.view_sdea_role_overview (
    type,
    type_id,
    "ROLE GROUP",
    "ROLE GROUP ID",
    role,
    "ROLE ID"
) as
    select
        types.type,
        types.type_id,
        rolegroup.lv_charval1 "ROLE GROUP",
        rolegroup.lv_numval1  "ROLE GROUP ID",
        role.lv_charval1      role,
        role.lv_numval1       "ROLE ID"
    from
        gom_lv            role
        left join (
            select
                lv_charval1,
                lv_numval1,
                lv_numval2
            from
                gom_lv
            where
                lv_refid = 69
        )                 rolegroup
        left join view_master_types types on types.type_id = rolegroup.lv_numval2 --OR ROLEGROUP.LV_NUMVAL2 is null  
         on rolegroup.lv_numval1 = role.lv_numval2
    where
        role.lv_refid = 95
    order by
        1 asc,
        2 asc;

