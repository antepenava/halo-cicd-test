-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329974659 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_internal_outcome.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_internal_outcome.sql:null:8ba371292bbfb341325fa16497fc772e85bb5aa1:create

create or replace force editionable view interface_datamart.vw_lk_mir_internal_outcome (
    internal_outcome_id,
    internal_outcome_desc,
    last_modified_date
) as
    select
        lv_numval1                         internal_outcome_id,
        lv_charval1                        internal_outcome_desc,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 172;

