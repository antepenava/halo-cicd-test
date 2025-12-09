-- liquibase formatted sql
-- changeset HALO:1764329078739 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_licenses.sql
-- sqlcl_snapshot src/database/halo/views/vw_licenses.sql:null:0e36e93770879a3ea49f85d038b9d5db33865761:create

create or replace force editionable view halo.vw_licenses (
    mp_master_id,
    mp_revision,
    mpd_mp_id,
    full_name,
    lic_master_id,
    lic_revision,
    mpd_mp_license_id,
    trade_name,
    auth_num
) as
    select
        mp.master_id          mp_master_id,
        mp.revision           mp_revision,
        mp.mpd_mp_id          mpd_mp_id,
        gm_mp.master_title    full_name,
        lic.master_id         lic_master_id,
        lic.revision          lic_revision,
        lic.mpd_mp_license_id mpd_mp_license_id,
        lic.trade_name        trade_name,
        lic.auth_num          auth_num
    from
             halo.gom_process_master gm_mp
        join halo.mpd_mp             mp on mp.master_id = gm_mp.master_id
                               and mp.revision = gm_mp.revision
        join halo.gom_process_master gm_lic on gm_lic.master_parent_id = gm_mp.master_parent_id
        join halo.mpd_mp_license     lic on gm_lic.master_id = lic.master_id
                                        and gm_lic.revision = lic.revision
    where
            gm_mp.current_revision = 1
        and nvl(gm_mp.master_deactivated, 0) = 0;

