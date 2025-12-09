-- liquibase formatted sql
-- changeset HALO:1764329079335 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_classification.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_classification.sql:null:59bf2870707dc0539ce8f83d0bf7c9a444326ada:create

create or replace force editionable view halo.vw_lk_mir_classification (
    lk_mir_classification_id,
    classification_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_classification_id,
        lv_charval1                        classification_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 161;

