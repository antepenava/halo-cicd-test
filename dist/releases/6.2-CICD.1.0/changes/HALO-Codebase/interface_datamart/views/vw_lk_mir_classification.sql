-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329973769 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_classification.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_classification.sql:null:c38c5b3ed777d134cb4531acff1ca0037b8e7738:create

create or replace force editionable view interface_datamart.vw_lk_mir_classification (
    classification_id,
    classification_name,
    last_modified_date
) as
    select
        lv_numval1                         classification_id,
        lv_charval1                        classification_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 161;

