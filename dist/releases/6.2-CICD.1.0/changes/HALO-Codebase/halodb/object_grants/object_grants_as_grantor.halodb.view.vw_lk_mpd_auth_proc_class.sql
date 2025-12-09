-- liquibase formatted sql
-- changeset HALODB:1764246588759 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_auth_proc_class.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_auth_proc_class.sql:null:63a0e71c3aa129896737e539a9ac8a5a9b40b58f:create

grant select on halodb.vw_lk_mpd_auth_proc_class to halo;

grant select on halodb.vw_lk_mpd_auth_proc_class to interface_datamart with grant option;

