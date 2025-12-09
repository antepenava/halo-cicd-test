-- liquibase formatted sql
-- changeset HALO:1764329056987 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_master_territories.sql
-- sqlcl_snapshot src/database/halo/views/view_master_territories.sql:null:c5d2f850af810dc9e5e072c6178e986190519e35:create

create or replace force editionable view halo.view_master_territories (
    master_id,
    revision,
    territories,
    regions
) as
    select
        gxt.gxt_master_id                                        master_id,
        gxt.gxt_revision                                         revision,
        listagg(vt.territory, ', ' on overflow truncate '[...]') territories,
        listagg(vt.region, ', ' on overflow truncate '[...]')    regions
    from
        view_territories               vt
        left join gom_process_master_x_territory gxt on gxt.gxt_territory_id = vt.territory_id
    group by
        gxt.gxt_master_id,
        gxt.gxt_revision;

