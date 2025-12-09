-- liquibase formatted sql
-- changeset HALODB:1764329920437 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_name_variation_type_gc.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_name_variation_type_gc.sql:null:107ec6e9f2d4aeabc24663114cacff433934ad5f:create

create or replace force editionable view halodb.vw_lk_mpd_name_variation_type_gc (
    rid,
    lk_mpd_name_variation_type_id,
    lk_mpd_name_variation_type_generate,
    lk_mpd_name_variation_type_code,
    lk_mpd_name_variation_type_name
) as
    select
        lk.rowid    as rid,
        lv_numval1  as lk_mpd_name_variation_type_id,
        lv_numval2  as lk_mpd_name_variation_type_generate,
        lv_charval2 as lk_mpd_name_variation_type_code,
        lv_charval1 as lk_mpd_name_variation_type_name
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100584
        and ( ( lk.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID') )  -- See own Tenant
              or ( sys_context('halo_ctx', 'HALO_ENTITY_ID') = 1 )  -- Admin see all Tenants
               )
        and lk.nullified_date is null;

