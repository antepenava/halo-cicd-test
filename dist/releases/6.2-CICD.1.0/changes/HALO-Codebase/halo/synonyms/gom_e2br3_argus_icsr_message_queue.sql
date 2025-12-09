-- liquibase formatted sql
-- changeset HALO:1764328966048 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_argus_icsr_message_queue.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_argus_icsr_message_queue.sql:null:31f74f786814329c9c4ca4a521ab2c4192807536:create

create or replace editionable synonym halo.gom_e2br3_argus_icsr_message_queue for halodb.vw_gom_e2br3_argus_icsr_message_queue;

