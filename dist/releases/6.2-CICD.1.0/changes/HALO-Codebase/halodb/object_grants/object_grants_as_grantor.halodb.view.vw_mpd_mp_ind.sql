-- liquibase formatted sql
-- changeset HALODB:1764246596790 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_ind.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_ind.sql:null:b369cf30c4afc2f50a06b141987af5908dd50c68:create

grant delete on halodb.vw_mpd_mp_ind to halo;

grant insert on halodb.vw_mpd_mp_ind to halo;

grant select on halodb.vw_mpd_mp_ind to halo with grant option;

grant select on halodb.vw_mpd_mp_ind to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_ind to halo;

