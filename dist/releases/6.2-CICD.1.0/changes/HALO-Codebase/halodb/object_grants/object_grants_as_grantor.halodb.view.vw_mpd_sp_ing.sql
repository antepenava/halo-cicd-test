-- liquibase formatted sql
-- changeset HALODB:1764246598296 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sp_ing.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sp_ing.sql:null:4c33602a55728441fee5773c34fc2cd16685b539:create

grant delete on halodb.vw_mpd_sp_ing to halo;

grant insert on halodb.vw_mpd_sp_ing to halo;

grant select on halodb.vw_mpd_sp_ing to halo with grant option;

grant select on halodb.vw_mpd_sp_ing to interface_datamart with grant option;

grant update on halodb.vw_mpd_sp_ing to halo;

