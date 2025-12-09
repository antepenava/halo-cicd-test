-- liquibase formatted sql
-- changeset HALO:1764246564054 stripComments:false  logicalFilePath:HALO-Codebase\halo\type_specs\nv_pair_table.sql
-- sqlcl_snapshot src/database/halo/type_specs/nv_pair_table.sql:null:f5dd53a9242164dde6420d40c57d53142ad86dab:create

create or replace type halo.nv_pair_table as
    table of nv_pair_t
/

