-- liquibase formatted sql
-- changeset HALODB:1764246598074 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sci_ing_grp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sci_ing_grp.sql:null:1211d32954293196e3fe658e5765a3352985bf2f:create

grant delete on halodb.vw_mpd_sci_ing_grp to halo;

grant insert on halodb.vw_mpd_sci_ing_grp to halo;

grant select on halodb.vw_mpd_sci_ing_grp to halo with grant option;

grant select on halodb.vw_mpd_sci_ing_grp to interface_datamart with grant option;

grant update on halodb.vw_mpd_sci_ing_grp to halo;

