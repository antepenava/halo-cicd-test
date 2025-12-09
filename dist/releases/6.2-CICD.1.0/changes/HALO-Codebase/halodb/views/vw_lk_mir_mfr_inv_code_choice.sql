-- liquibase formatted sql
-- changeset HALODB:1764329918774 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_mfr_inv_code_choice.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_mfr_inv_code_choice.sql:null:470ddb87389cbfab3ebe7e9fd8d9def9b82dfabf:create

create or replace force editionable view halodb.vw_lk_mir_mfr_inv_code_choice (
    lk_mir_mfr_inv_code_choice_id,
    code_choice_name,
    last_modified
) as
    select
        lk.lv_numval1                            as lk_mir_mfr_inv_code_choice_id,
        lk.lv_charval1                           as code_choice_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 175
        and lk.entity_id = 1;

