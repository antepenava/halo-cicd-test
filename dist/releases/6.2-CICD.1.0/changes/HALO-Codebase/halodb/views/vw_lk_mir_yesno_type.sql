-- liquibase formatted sql
-- changeset HALODB:1764329919393 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_yesno_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_yesno_type.sql:null:765ee41aa621c69931ee6e0f7dec519eab730426:create

create or replace force editionable view halodb.vw_lk_mir_yesno_type (
    yesno_type_id,
    yesno_type_code,
    yesno_type_name,
    last_modified
) as
    select
        lk.lv_numval1                            as yesno_type_id,
        lk.lv_charval2                           as yesno_type_code,
        lk.lv_charval1                           as yesno_type_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 179
        and lk.entity_id = 1;

