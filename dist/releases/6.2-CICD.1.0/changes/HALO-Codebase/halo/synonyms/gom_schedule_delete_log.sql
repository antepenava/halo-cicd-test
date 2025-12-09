-- liquibase formatted sql
-- changeset HALO:1764328976840 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_schedule_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_schedule_delete_log.sql:null:1a096b18bb8a70b777e428779ebaff161450fe4a:create

create or replace editionable synonym halo.gom_schedule_delete_log for halodb.vw_gom_schedule_delete_log;

