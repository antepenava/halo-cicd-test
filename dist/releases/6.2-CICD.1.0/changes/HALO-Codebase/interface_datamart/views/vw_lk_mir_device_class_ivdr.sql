-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329973990 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_device_class_ivdr.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_device_class_ivdr.sql:null:77a06305fc3ed35e0572a856e1e91939924d916f:create

create or replace force editionable view interface_datamart.vw_lk_mir_device_class_ivdr (
    device_class_ivdr_id,
    device_class_ivdr_desc,
    last_modified_date
) as
    select
        lv_numval1                         device_class_ivdr_id,
        lv_charval1                        device_class_ivdr_desc,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 168;

