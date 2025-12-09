-- liquibase formatted sql
-- changeset HALO:1764328970568 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_event_listedness_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_event_listedness_delete_log.sql:null:8290175d91ab3ca263555f7cd05b2bb141d9d834:create

create or replace editionable synonym halo.gom_event_listedness_delete_log for halodb.vw_gom_event_listedness_delete_log;

