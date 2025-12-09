-- liquibase formatted sql
-- changeset HALO:1764328993939 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_event_queue.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_event_queue.sql:null:d4624897d7540d11aef701683a543752b560eae5:create

create or replace editionable synonym halo.mpd_event_queue for halodb.vw_mpd_event_queue;

