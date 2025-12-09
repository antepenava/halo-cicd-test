-- liquibase formatted sql
-- changeset HALODB:1764329919531 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_auth_proc.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_auth_proc.sql:null:a072363ccfc05ab042a371d67059a4e5a4e13b7c:create

create or replace force editionable view halodb.vw_lk_mpd_auth_proc (
    id,
    code,
    description,
    cap_flag
) as
    select
        lk.lv_numval1  as id,
        lk.lv_charval2 as code,
        lk.lv_charval1 as description,
        lk.lv_numval2  as cap_flag
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 166596
        and lk.entity_id = 1;

