-- liquibase formatted sql
-- changeset HALO:1764328966177 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_argus_message_queue.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_argus_message_queue.sql:null:7645fb9b1ababfa28a45d56709635e5ccc8d3048:create

create or replace editionable synonym halo.gom_e2br3_argus_message_queue for halodb.vw_gom_e2br3_argus_message_queue;

