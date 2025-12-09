-- liquibase formatted sql
-- changeset HALODB:1764329940123 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_system_config.sql
-- sqlcl_snapshot src/database/halodb/views/vw_system_config.sql:null:20294a688aed4ca142edc30228a9a1f315b56fff:create

create or replace force editionable view halodb.vw_system_config (
    pk,
    parameter,
    key,
    value,
    notes,
    safe_to_share,
    created_date,
    updated_date,
    parameter_u,
    key_u,
    parameter_key_u,
    entity_id
) as
    select
        lk.lv_id                 as pk,
        lk.lv_charval1           as parameter,
        lk.lv_charval3           as key,
        lk.lv_charval2           as value,
        lk.lv_charval4           as notes,
        lk.lv_numval1            as safe_to_share,
        lk.lv_createtime         as created_date,
        lk.lv_lastchanged        as updated_date,
        upper(lk.lv_charval1)    as parameter_u,
        upper(lk.lv_charval3)    as key_u,
        upper(lk.lv_charval1)
        || '|'
        || upper(lk.lv_charval3) as parameter_key_u,
        lk.entity_id
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 45
        and ( ( lk.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID') )
              or ( ( lk.entity_id = 1 )
                   and not exists (
            select
                1
            from
                halodb.gom_lv lk2
            where
                    lk2.lv_refid = lk.lv_refid
                and lk2.lv_numval1 = lk.lv_numval1
                and lk2.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        ) ) )
        and lk.nullified_date is null;

