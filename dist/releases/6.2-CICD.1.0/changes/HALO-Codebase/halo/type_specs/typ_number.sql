-- liquibase formatted sql
-- changeset HALO:1764246564191 stripComments:false  logicalFilePath:HALO-Codebase\halo\type_specs\typ_number.sql
-- sqlcl_snapshot src/database/halo/type_specs/typ_number.sql:null:dc1c3350626fc64fd591a8bf1e0bc1d487e3cb8b:create

create or replace type halo.typ_number is
    table of number;
/

