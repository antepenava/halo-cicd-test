-- liquibase formatted sql
-- changeset HALODB:1764246599136 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_substance_name_misspelling_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_substance_name_misspelling_delete_log.sql:null:d653caac0396344368460ac1e59873946e1012ad:create

grant delete on halodb.vw_mpd_substance_name_misspelling_delete_log to halo;

grant insert on halodb.vw_mpd_substance_name_misspelling_delete_log to halo;

grant select on halodb.vw_mpd_substance_name_misspelling_delete_log to halo with grant option;

grant select on halodb.vw_mpd_substance_name_misspelling_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_substance_name_misspelling_delete_log to halo;

