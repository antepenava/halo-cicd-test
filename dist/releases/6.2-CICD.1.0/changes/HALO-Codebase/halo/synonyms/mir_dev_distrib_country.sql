-- liquibase formatted sql
-- changeset HALO:1764328988539 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_dev_distrib_country.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_dev_distrib_country.sql:null:4cde592873450d0b67542ca9b17bd00e025733df:create

create or replace editionable synonym halo.mir_dev_distrib_country for halodb.vw_mir_dev_distrib_country;

