-- liquibase formatted sql
-- changeset HALODB:1764329695512 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mhra_val_rules_load.sql
-- sqlcl_snapshot src/database/halodb/tables/mhra_val_rules_load.sql:null:375ebd98c0778c585b072b32fa091216ec37e55a:create

create table halodb.mhra_val_rules_load (
    "LV ID VAL"        number(10, 0) not null enable,
    "LV ID FORM"       number(10, 0) not null enable,
    "LV ID DATA"       number(10, 0) not null enable,
    "REFID VAL"        number,
    "REFID FORM"       number,
    "REFID DATA"       number,
    "NUMVAL1 VAL"      number,
    "NUMVAL3 FORM"     number,
    "NUMVAL3 VAL"      number,
    "NUMVAL1 DATA"     number,
    "NUMVAL2 FORM"     number,
    "LV_CHARVAL1 VAL"  varchar2(4000 char),
    "NUMVAL1 FORM"     number,
    "LV_CHARVAL1 DATA" varchar2(4000 char),
    "LV_CHARVAL2 VAL"  varchar2(4000 char),
    "LV_CHARVAL2 DATA" varchar2(4000 char),
    "LV_CHARVAL3 VAL"  varchar2(4000 char)
);

