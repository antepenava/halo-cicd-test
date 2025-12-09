-- liquibase formatted sql
-- changeset HALO:1764246564266 stripComments:false  logicalFilePath:HALO-Codebase\halo\type_specs\typ_report_criteria_list.sql
-- sqlcl_snapshot src/database/halo/type_specs/typ_report_criteria_list.sql:null:80f0c414eba557545cad6ce94f18b2e269a899ff:create

create or replace type halo.typ_report_criteria_list as
    table of halo.obj_report_criteria_list;
/

