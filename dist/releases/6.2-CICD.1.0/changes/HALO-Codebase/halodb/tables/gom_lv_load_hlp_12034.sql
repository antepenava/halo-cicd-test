-- liquibase formatted sql
-- changeset HALODB:1764329662780 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_lv_load_hlp_12034.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_lv_load_hlp_12034.sql:null:5a9a6ed0447006977cf4f8bcdbb757b91fadcf4f:create

create table halodb.gom_lv_load_hlp_12034 (
    lv_id              number,
    lv_refid           number,
    lv_numval1         number,
    lv_numval2         number,
    lv_charval1        varchar2(2000 byte),
    lv_charval2        varchar2(2000 byte),
    lv_charval3        varchar2(2000 byte),
    updated_validation varchar2(2000 byte),
    lv_numval3         number,
    entity_id          number
);

