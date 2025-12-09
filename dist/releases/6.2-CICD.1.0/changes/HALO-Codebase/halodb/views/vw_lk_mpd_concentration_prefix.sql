-- liquibase formatted sql
-- changeset HALODB:1764329919890 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_concentration_prefix.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_concentration_prefix.sql:null:c594c60eed00720d506e396aad48cc1e4de03eb3:create

create or replace force editionable view halodb.vw_lk_mpd_concentration_prefix (
    lk_mpd_concentration_prefix_id,
    lk_mpd_concentration_prefix_code,
    lk_mpd_concentration_prefix_name,
    last_modified_date
) as
    select
        lk.lv_numval1         as lk_mpd_concentration_prefix_id,
        lk.lv_charval2        as lk_mpd_concentration_prefix_code,
        lk.lv_charval1        as lk_mpd_concentration_prefix_name,
        lk.last_modified_date as last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100588
        and lk.entity_id = 1;

