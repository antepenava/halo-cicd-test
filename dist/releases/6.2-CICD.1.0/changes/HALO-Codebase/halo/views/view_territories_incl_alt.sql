-- liquibase formatted sql
-- changeset HALO:1764329075548 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_territories_incl_alt.sql
-- sqlcl_snapshot src/database/halo/views/view_territories_incl_alt.sql:null:3f0225decb154e94895770dd4c63e21ca39dc6a3:create

create or replace force editionable view halo.view_territories_incl_alt (
    territory,
    territory_id,
    region_id,
    region,
    iso2char,
    iso3char
) as
    (
        select
            lv_charval1 territory,
            lv_numval1  territory_id,
            reg.region_id,
            reg.region,
            lv_charval2 iso2char,
            lv_charval3 iso3char
        from
            gom_lv
            left join view_regions reg on reg.region_id = gom_lv.lv_numval2
        where
            gom_lv.lv_refid = 1
        union
        select
            alt_terr.lv_charval1 territory,
            terr.lv_numval1      territory_id,
            reg.region_id,
            reg.region,
            terr.lv_charval2     iso2char,
            terr.lv_charval3     iso3char
        from
                 gom_lv alt_terr
            join gom_lv       terr on terr.lv_numval1 = alt_terr.lv_numval2
            left join view_regions reg on reg.region_id = terr.lv_numval2
        where
                alt_terr.lv_refid = 102511
            and terr.lv_refid = 1
    );

