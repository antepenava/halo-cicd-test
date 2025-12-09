-- liquibase formatted sql
-- changeset HALODB:1764246597970 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_misspelling.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_misspelling.sql:null:f9e80d4e8bfda81fcaa8a7933e1086495f225fd1:create

grant delete on halodb.vw_mpd_pi_misspelling to halo;

grant insert on halodb.vw_mpd_pi_misspelling to halo;

grant select on halodb.vw_mpd_pi_misspelling to halo with grant option;

grant select on halodb.vw_mpd_pi_misspelling to interface_datamart with grant option;

grant update on halodb.vw_mpd_pi_misspelling to halo;

