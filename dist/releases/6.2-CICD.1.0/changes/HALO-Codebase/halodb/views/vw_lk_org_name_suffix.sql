-- liquibase formatted sql
-- changeset HALODB:1764329920997 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_org_name_suffix.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_org_name_suffix.sql:null:7e27c0f03ca1fe622f9f46f1ca32e0eb0c8baaac:create

create or replace force editionable view halodb.vw_lk_org_name_suffix (
    lk_org_name_suffix_id,
    lk_org_name_suffix_token
) as
    select
        lk.lv_numval1  lk_org_name_suffix_id,
        lk.lv_charval1 lk_org_name_suffix_token
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100600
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

