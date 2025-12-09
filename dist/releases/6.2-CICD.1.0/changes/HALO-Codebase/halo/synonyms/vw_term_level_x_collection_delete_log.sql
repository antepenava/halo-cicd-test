-- liquibase formatted sql
-- changeset HALO:1764329002621 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\vw_term_level_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/vw_term_level_x_collection_delete_log.sql:null:a29ad469801cf15600f817cbde11ab7188e970d2:create

create or replace editionable synonym halo.vw_term_level_x_collection_delete_log for halodb.vw_term_level_x_collection_delete_log;

