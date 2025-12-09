-- liquibase formatted sql
-- changeset HALO:1764328980942 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_xsd.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_xsd.sql:null:717b313212fd554b8c3c3222094e74d1addda545:create

create or replace editionable synonym halo.gom_xsd for halodb.vw_gom_xsd;

