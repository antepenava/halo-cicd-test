-- liquibase formatted sql
-- changeset HALODB:1764246571067 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.mpd_pi.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.mpd_pi.sql:null:a0efb0d102826b2563a24b2e6fc04332b9b47855:create

grant select on halodb.mpd_pi to halo;

