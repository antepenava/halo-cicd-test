-- liquibase formatted sql
-- changeset HALODB:1764329917898 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_device_class_ivdr.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_device_class_ivdr.sql:null:3c43dcaf796f728433dca3ef6a1a8f44668c6d49:create

create or replace force editionable view halodb.vw_lk_mir_device_class_ivdr (
    lk_mir_device_class_ivdr_id,
    device_class_ivdr_name
) as
    select
        lv_numval1  as lk_mir_device_class_ivdr_id,
        lv_charval1 as device_class_ivdr_name
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 168
        and lk.entity_id = 1;

