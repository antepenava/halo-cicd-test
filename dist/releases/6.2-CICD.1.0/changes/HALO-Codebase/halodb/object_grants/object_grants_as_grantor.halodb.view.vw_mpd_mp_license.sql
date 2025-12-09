-- liquibase formatted sql
-- changeset HALODB:1764325022285 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_license.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_license.sql:null:d7441633f680fdaea4f5c161cc7f270e69721e31:create

grant delete on halodb.vw_mpd_mp_license to halo;

grant insert on halodb.vw_mpd_mp_license to halo;

grant select on halodb.vw_mpd_mp_license to halo with grant option;

grant select on halodb.vw_mpd_mp_license to interface_datamart with grant option;

-- grant select on halodb.vw_mpd_mp_license to utplsql3;

grant update on halodb.vw_mpd_mp_license to halo;

