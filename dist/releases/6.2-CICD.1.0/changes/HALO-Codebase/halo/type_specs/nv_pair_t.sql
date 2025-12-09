-- liquibase formatted sql
-- changeset HALO:1764246563992 stripComments:false  logicalFilePath:HALO-Codebase\halo\type_specs\nv_pair_t.sql
-- sqlcl_snapshot src/database/halo/type_specs/nv_pair_t.sql:null:41e1808d545b4c7f84b09b0a15f55fac00780696:create

create or replace type halo.nv_pair_t as object (
        name  varchar2(32 char),
        value varchar2(2000 char)
);
/

