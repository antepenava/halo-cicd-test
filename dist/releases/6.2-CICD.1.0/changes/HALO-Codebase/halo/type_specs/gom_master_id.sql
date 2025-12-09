-- liquibase formatted sql
-- changeset HALO:1764246563853 stripComments:false  logicalFilePath:HALO-Codebase\halo\type_specs\gom_master_id.sql
-- sqlcl_snapshot src/database/halo/type_specs/gom_master_id.sql:null:e0edb774834655e3ded3b95d0308c1f0c931d8da:create

create or replace type halo.gom_master_id as
    table of integer
/

