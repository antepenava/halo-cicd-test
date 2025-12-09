create or replace force editionable view halo.gom_orgentity_territory_link (
    territory_id,
    territory,
    organization_id,
    orgentity
) as
    select distinct
        ter.lv_numval1   territory_id,
        ter.lv_charval1  territory,
        gx.gxt_master_id organization_id,
        org.master_title orgentity
    from
             gom_lv ter
        join gom_process_master_x_territory gx on gxt_territory_id = ter.lv_numval1
        join gom_process_master             org on org.master_wf_id in ( 83, 1221, 1282 )
                                       and org.current_revision = 1
                                       and org.master_id = gx.gxt_master_id
                                       and org.revision = gx.gxt_revision
    where
        ter.lv_refid = 1;


-- sqlcl_snapshot {"hash":"58a2d3a435cb62a3ad147f694857be15b89bcec2","type":"VIEW","name":"GOM_ORGENTITY_TERRITORY_LINK","schemaName":"HALO","sxml":""}