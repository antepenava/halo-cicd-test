-- liquibase formatted sql
-- changeset HALO:1764328971340 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_json_message_queue.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_json_message_queue.sql:null:ea66a7c9e011746f6fce161cb5d3d0f40d1b5b2e:create

create or replace editionable synonym halo.gom_json_message_queue for halodb.vw_gom_json_message_queue;

