-- liquibase formatted sql
-- changeset HALODB:1764329695601 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mhra_val_rules_load_copy.sql
-- sqlcl_snapshot src/database/halodb/tables/mhra_val_rules_load_copy.sql:null:dd607268594005c739efdbd887839c8342376d81:create

create table halodb.mhra_val_rules_load_copy (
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

