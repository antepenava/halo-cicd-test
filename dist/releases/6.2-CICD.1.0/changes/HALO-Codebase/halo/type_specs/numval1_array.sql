-- liquibase formatted sql
-- changeset HALO:1764246563918 stripComments:false  logicalFilePath:HALO-Codebase\halo\type_specs\numval1_array.sql
-- sqlcl_snapshot src/database/halo/type_specs/numval1_array.sql:null:f5b3cd4bdf3572b7bd0ccc659253be7859b16d6a:create

create or replace type halo.numval1_array is
    table of varchar2(4000);
/

