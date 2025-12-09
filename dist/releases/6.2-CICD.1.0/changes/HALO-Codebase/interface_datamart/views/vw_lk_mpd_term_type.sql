-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329976700 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_term_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_term_type.sql:null:66da31bc6ff5f9f45f5464f3abec59449b845eab:create

create or replace force editionable view interface_datamart.vw_lk_mpd_term_type (
    term_type_id,
    term_type_code,
    term_type_name,
    last_modified_date
) as
    select
        lv_numval1     term_type_id,
        lv_charval2    term_type_code,
        lv_charval1    term_type_name,
        lv_lastchanged last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 100581;

