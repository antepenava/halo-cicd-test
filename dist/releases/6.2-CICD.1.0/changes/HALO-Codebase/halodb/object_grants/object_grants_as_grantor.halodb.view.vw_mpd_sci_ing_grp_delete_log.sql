-- liquibase formatted sql
-- changeset HALODB:1764246598110 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sci_ing_grp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sci_ing_grp_delete_log.sql:null:285bc1c4b8eae932b2e40c98ca125d9112a0b931:create

grant delete on halodb.vw_mpd_sci_ing_grp_delete_log to halo;

grant insert on halodb.vw_mpd_sci_ing_grp_delete_log to halo;

grant select on halodb.vw_mpd_sci_ing_grp_delete_log to halo with grant option;

grant select on halodb.vw_mpd_sci_ing_grp_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_sci_ing_grp_delete_log to halo;

