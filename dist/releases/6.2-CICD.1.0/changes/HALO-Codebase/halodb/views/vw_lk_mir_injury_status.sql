-- liquibase formatted sql
-- changeset HALODB:1764329918551 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_injury_status.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_injury_status.sql:null:7401adc2e56cfef10a966e009d92596a83e74d77:create

create or replace force editionable view halodb.vw_lk_mir_injury_status (
    injury_status_id,
    injury_status_name,
    last_modified
) as
    select
        lk.lv_numval1                            as injury_status_id,
        lk.lv_charval1                           as injury_status_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 181
        and lk.entity_id = 1;

