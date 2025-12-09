-- liquibase formatted sql
-- changeset HALODB:1764246599105 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_substance_name_misspelling.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_substance_name_misspelling.sql:null:514325b5e5f0c2d7471b5feab47ba3892b887a24:create

grant delete on halodb.vw_mpd_substance_name_misspelling to halo;

grant insert on halodb.vw_mpd_substance_name_misspelling to halo;

grant select on halodb.vw_mpd_substance_name_misspelling to halo with grant option;

grant select on halodb.vw_mpd_substance_name_misspelling to interface_datamart with grant option;

grant update on halodb.vw_mpd_substance_name_misspelling to halo;

