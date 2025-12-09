-- liquibase formatted sql
-- changeset HALODB:1764246597806 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_inspecific_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_inspecific_term_delete_log.sql:null:c3cd34eec8765e02eb3c8ffdd9d0a53088f5671e:create

grant delete on halodb.vw_mpd_pi_inspecific_term_delete_log to halo;

grant insert on halodb.vw_mpd_pi_inspecific_term_delete_log to halo;

grant select on halodb.vw_mpd_pi_inspecific_term_delete_log to halo with grant option;

grant select on halodb.vw_mpd_pi_inspecific_term_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_pi_inspecific_term_delete_log to halo;

