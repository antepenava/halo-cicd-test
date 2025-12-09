-- liquibase formatted sql
-- changeset HALO:1764246564339 stripComments:false  logicalFilePath:HALO-Codebase\halo\type_specs\typ_tbl_of_string.sql
-- sqlcl_snapshot src/database/halo/type_specs/typ_tbl_of_string.sql:null:ce71db63614b4dcf1e9810190572b21c01c5b728:create

create or replace type halo.typ_tbl_of_string is
    table of varchar2(4000 char);
/

