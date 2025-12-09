-- liquibase formatted sql
-- changeset HALODB:1764246589068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_device_reg_status.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_device_reg_status.sql:null:1103ba393b67eaf81f949e881bde3a10953faa98:create

grant delete on halodb.vw_lk_mpd_device_reg_status to halo;

grant insert on halodb.vw_lk_mpd_device_reg_status to halo;

grant select on halodb.vw_lk_mpd_device_reg_status to halo with grant option;

grant select on halodb.vw_lk_mpd_device_reg_status to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_device_reg_status to halo;

