-- liquibase formatted sql
-- changeset HALODB:1764246597773 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_inspecific_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_inspecific_term.sql:null:f2722db94970f979419afcfcf58aa43a5ff0f814:create

grant delete on halodb.vw_mpd_pi_inspecific_term to halo;

grant insert on halodb.vw_mpd_pi_inspecific_term to halo;

grant select on halodb.vw_mpd_pi_inspecific_term to halo with grant option;

grant select on halodb.vw_mpd_pi_inspecific_term to interface_datamart with grant option;

grant update on halodb.vw_mpd_pi_inspecific_term to halo;

