-- liquibase formatted sql
-- changeset HALODB:1764246598149 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sci_ing_grp_ing.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sci_ing_grp_ing.sql:null:d7dcad3f6f5ff180f0a4ed9e478c7e6edf9a7fc8:create

grant delete on halodb.vw_mpd_sci_ing_grp_ing to halo;

grant insert on halodb.vw_mpd_sci_ing_grp_ing to halo;

grant select on halodb.vw_mpd_sci_ing_grp_ing to halo with grant option;

grant select on halodb.vw_mpd_sci_ing_grp_ing to interface_datamart with grant option;

grant update on halodb.vw_mpd_sci_ing_grp_ing to halo;

