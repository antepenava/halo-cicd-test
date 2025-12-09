-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329973508 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_boolean_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_boolean_type.sql:null:0972d7fe538435461760ff352c5383550cb1a4f3:create

create or replace force editionable view interface_datamart.vw_lk_boolean_type (
    lk_boolean_type_id,
    boolean_code,
    boolean_name,
    last_modified_date
) as
    select
        src.lv_numval1     as lk_boolean_type_id,
        src.lv_charval2    as boolean_code,
        src.lv_charval1    as boolean_name,
        src.lv_lastchanged as last_modified_date
    from
        halodb.vw_gom_lv src
    where
        src.lv_refid = 100587;

