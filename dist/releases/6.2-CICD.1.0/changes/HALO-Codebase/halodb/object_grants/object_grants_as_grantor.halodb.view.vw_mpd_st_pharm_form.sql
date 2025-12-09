-- liquibase formatted sql
-- changeset HALODB:1764246598707 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_st_pharm_form.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_st_pharm_form.sql:null:ad613acc5ca6dadfd78330dfa1c326cc8ac2a539:create

grant delete on halodb.vw_mpd_st_pharm_form to halo;

grant insert on halodb.vw_mpd_st_pharm_form to halo;

grant select on halodb.vw_mpd_st_pharm_form to halo with grant option;

grant select on halodb.vw_mpd_st_pharm_form to interface_datamart with grant option;

grant update on halodb.vw_mpd_st_pharm_form to halo;

