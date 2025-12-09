-- liquibase formatted sql
-- changeset HALO:1764328970232 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_icsr_message_queue.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_icsr_message_queue.sql:null:bed339f97a6b2225046fa2e0ef11e18a15d2b66a:create

create or replace editionable synonym halo.gom_e2br3_icsr_message_queue for halodb.vw_gom_e2br3_icsr_message_queue;

