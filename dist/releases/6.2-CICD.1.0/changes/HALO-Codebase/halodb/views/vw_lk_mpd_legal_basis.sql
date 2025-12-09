-- liquibase formatted sql
-- changeset HALODB:1764329920301 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_legal_basis.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_legal_basis.sql:null:a7fef9197a47dbeff0b702957f18c693bf8f67b5:create

create or replace force editionable view halodb.vw_lk_mpd_legal_basis (
    lk_mpd_legal_basis_id,
    lk_mpd_legal_basis_code,
    lk_mpd_legal_basis_name,
    last_modified_date
) as
    select
        lk.lv_numval1         as lk_mpd_legal_basis_id,
        lk.lv_charval2        as lk_mpd_legal_basis_code,
        lk.lv_charval1        as lk_mpd_legal_basis_name,
        lk.last_modified_date as last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100573
        and lk.entity_id = 1;

