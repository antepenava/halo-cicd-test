-- liquibase formatted sql
-- changeset HALO:1764246564122 stripComments:false  logicalFilePath:HALO-Codebase\halo\type_specs\obj_report_criteria_list.sql
-- sqlcl_snapshot src/database/halo/type_specs/obj_report_criteria_list.sql:null:52f4b1d320f1acd49efe81add9cb20772f4a3116:create

create or replace type halo.obj_report_criteria_list as object (
        master_id  number(38, 10),
        revision   number(38, 10),
        product_id number(38, 10),
        event_id   number(38, 10)
);
/

