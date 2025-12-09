-- liquibase formatted sql
-- changeset HALODB:1764246589516 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_term_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_term_type.sql:null:724817fe80fbe4d30b98039fd63333e201614f93:create

grant delete on halodb.vw_lk_mpd_term_type to halo;

grant insert on halodb.vw_lk_mpd_term_type to halo;

grant select on halodb.vw_lk_mpd_term_type to halo with grant option;

grant select on halodb.vw_lk_mpd_term_type to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_term_type to halo;

