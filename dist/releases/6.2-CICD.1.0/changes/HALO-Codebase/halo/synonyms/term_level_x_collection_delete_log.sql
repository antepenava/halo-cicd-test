-- liquibase formatted sql
-- changeset HALO:1764329001926 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\term_level_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/term_level_x_collection_delete_log.sql:null:3f426da8b4342250fecc553e86ccaa661d7ef8cd:create

create or replace editionable synonym halo.term_level_x_collection_delete_log for halodb.vw_term_level_x_collection_delete_log;

