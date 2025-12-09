-- liquibase formatted sql
-- changeset HALODB:1764246589184 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_legal_basis.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_legal_basis.sql:null:ff5f029df354596429091bf8b018741bc80561df:create

grant delete on halodb.vw_lk_mpd_legal_basis to halo;

grant insert on halodb.vw_lk_mpd_legal_basis to halo;

grant select on halodb.vw_lk_mpd_legal_basis to halo with grant option;

grant select on halodb.vw_lk_mpd_legal_basis to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_legal_basis to halo;

