-- liquibase formatted sql
-- changeset HALO:1764329012729 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_list_value_names.sql
-- sqlcl_snapshot src/database/halo/views/gom_list_value_names.sql:null:94aeab931d426bb4832a870bb04e0f6a59f27332:create

create or replace force editionable view halo.gom_list_value_names (
    listname,
    listid
) as
    select
        lv_charval1 listname,
        lv_numval1  listid
    from
        gom_lv
    where
        lv_refid = 15;

