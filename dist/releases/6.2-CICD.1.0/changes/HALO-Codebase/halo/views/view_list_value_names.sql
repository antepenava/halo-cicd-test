-- liquibase formatted sql
-- changeset HALO:1764329056823 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_list_value_names.sql
-- sqlcl_snapshot src/database/halo/views/view_list_value_names.sql:null:4309e1f9c00efa1bbb6a9c8a62e9969d7715f7c5:create

create or replace force editionable view halo.view_list_value_names (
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

