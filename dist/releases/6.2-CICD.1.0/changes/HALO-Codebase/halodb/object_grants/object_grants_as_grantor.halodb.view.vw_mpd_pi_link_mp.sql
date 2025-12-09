-- liquibase formatted sql
-- changeset HALODB:1764325023454 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_link_mp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_link_mp.sql:null:929ce2849d4292416596bb70e5688cb16cdea224:create

grant delete on halodb.vw_mpd_pi_link_mp to halo;

grant insert on halodb.vw_mpd_pi_link_mp to halo;

grant select on halodb.vw_mpd_pi_link_mp to halo with grant option;

grant select on halodb.vw_mpd_pi_link_mp to interface_datamart with grant option;

-- grant select on halodb.vw_mpd_pi_link_mp to utplsql3;

grant update on halodb.vw_mpd_pi_link_mp to halo;

