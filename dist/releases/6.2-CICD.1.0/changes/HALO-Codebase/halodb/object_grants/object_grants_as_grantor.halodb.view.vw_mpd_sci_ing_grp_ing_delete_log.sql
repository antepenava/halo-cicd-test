-- liquibase formatted sql
-- changeset HALODB:1764246598185 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sci_ing_grp_ing_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sci_ing_grp_ing_delete_log.sql:null:df8e2ca4735e55ab914eafd81e3e131958730332:create

grant delete on halodb.vw_mpd_sci_ing_grp_ing_delete_log to halo;

grant insert on halodb.vw_mpd_sci_ing_grp_ing_delete_log to halo;

grant select on halodb.vw_mpd_sci_ing_grp_ing_delete_log to halo with grant option;

grant select on halodb.vw_mpd_sci_ing_grp_ing_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_sci_ing_grp_ing_delete_log to halo;

