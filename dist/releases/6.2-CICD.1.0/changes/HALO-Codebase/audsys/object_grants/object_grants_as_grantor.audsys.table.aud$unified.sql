-- liquibase formatted sql
-- changeset AUDSYS:1764243442511 stripComments:false  logicalFilePath:HALO-Codebase\audsys\object_grants\object_grants_as_grantor.audsys.table.aud$unified.sql
-- sqlcl_snapshot src/database/audsys/object_grants/object_grants_as_grantor.audsys.table.aud$unified.sql:null:2cb51b796365f8e735ee883e337d3a25f45541c0:create

grant delete on audsys.aud$unified to halodb;

grant select on audsys.aud$unified to halodb;

