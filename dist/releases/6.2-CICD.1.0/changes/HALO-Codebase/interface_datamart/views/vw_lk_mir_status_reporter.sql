-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975351 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_status_reporter.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_status_reporter.sql:null:c4cb886d44f07b28c9fc2582c17c7e615d01e926:create

create or replace force editionable view interface_datamart.vw_lk_mir_status_reporter (
    status_reporter_id,
    status_reporter,
    last_modified_date
) as
    select
        lv_numval1     status_reporter_id,
        lv_charval1    status_reporter,
        lv_lastchanged last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 178;

