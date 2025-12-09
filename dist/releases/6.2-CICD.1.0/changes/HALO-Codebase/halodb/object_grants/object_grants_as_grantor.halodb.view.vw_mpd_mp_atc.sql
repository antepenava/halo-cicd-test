-- liquibase formatted sql
-- changeset HALODB:1764246596584 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_atc.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_atc.sql:null:e7d1c4d96481432f99c571812b242a22303a4c49:create

grant delete on halodb.vw_mpd_mp_atc to halo;

grant insert on halodb.vw_mpd_mp_atc to halo;

grant select on halodb.vw_mpd_mp_atc to halo with grant option;

grant select on halodb.vw_mpd_mp_atc to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_atc to halo;

