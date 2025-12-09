-- liquibase formatted sql
-- changeset HALO:1764328977077 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_search_configuration.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_search_configuration.sql:null:02b364e0232723f2ef75135475c2b2e06124f37e:create

create or replace editionable synonym halo.gom_search_configuration for halodb.vw_gom_search_configuration;

