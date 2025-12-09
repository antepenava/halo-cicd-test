-- liquibase formatted sql
-- changeset HALODB:1764329917685 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_classification.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_classification.sql:null:df13bd43b76f8a25279127643510b55d8ee6ecfc:create

create or replace force editionable view halodb.vw_lk_mir_classification (
    lk_mir_classification_id,
    classification_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_classification_id,
        lv_charval1                        classification_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 161
        and lk.entity_id = 1;

