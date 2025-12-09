-- liquibase formatted sql
-- changeset HALODB:1764246598740 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_st_pharm_form_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_st_pharm_form_delete_log.sql:null:621acd54ab92a9d5f9d08b39e96c67eb8e7145b6:create

grant delete on halodb.vw_mpd_st_pharm_form_delete_log to halo;

grant insert on halodb.vw_mpd_st_pharm_form_delete_log to halo;

grant select on halodb.vw_mpd_st_pharm_form_delete_log to halo with grant option;

grant select on halodb.vw_mpd_st_pharm_form_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_st_pharm_form_delete_log to halo;

