-- liquibase formatted sql
-- changeset HALODB:1764325021906 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp.sql:null:f1e8f49bf59ec4eaf0b2cf9a6cc718d06637f7a5:create

grant delete on halodb.vw_mpd_mp to halo;

grant insert on halodb.vw_mpd_mp to halo;

grant select on halodb.vw_mpd_mp to halo with grant option;

grant select on halodb.vw_mpd_mp to interface_datamart with grant option;

-- grant select on halodb.vw_mpd_mp to utplsql3;

grant update on halodb.vw_mpd_mp to halo;

