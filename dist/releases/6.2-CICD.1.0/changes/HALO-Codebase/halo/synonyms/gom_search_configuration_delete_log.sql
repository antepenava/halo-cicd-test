-- liquibase formatted sql
-- changeset HALO:1764328977141 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_search_configuration_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_search_configuration_delete_log.sql:null:1c9ca20622dfb68b54fa6e4570c9502b28857d6b:create

create or replace editionable synonym halo.gom_search_configuration_delete_log for halodb.vw_gom_search_configuration_delete_log;

