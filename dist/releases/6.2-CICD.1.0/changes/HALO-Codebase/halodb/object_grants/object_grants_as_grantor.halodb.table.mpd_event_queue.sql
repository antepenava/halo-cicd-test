-- liquibase formatted sql
-- changeset HALODB:1764246571036 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.mpd_event_queue.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.mpd_event_queue.sql:null:360750c5235e227ad888839b164f98ffe81a5585:create

grant insert on halodb.mpd_event_queue to halo;

grant select on halodb.mpd_event_queue to halo;

grant update on halodb.mpd_event_queue to halo;

