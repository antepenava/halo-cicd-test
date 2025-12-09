-- liquibase formatted sql
-- changeset HALO:1764329001857 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\term_level_x_collection.sql
-- sqlcl_snapshot src/database/halo/synonyms/term_level_x_collection.sql:null:803ebb18526a249745cf9272ab49ab9d4fd7074e:create

create or replace editionable synonym halo.term_level_x_collection for halodb.vw_term_level_x_collection;

