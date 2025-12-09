-- liquibase formatted sql
-- changeset HALODB:1764246593902 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_device_info_distrib.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_device_info_distrib.sql:null:23721f5225ae78956622a38ecd0c06d3301cc34b:create

grant delete on halodb.vw_mir_device_info_distrib to halo;

grant insert on halodb.vw_mir_device_info_distrib to halo;

grant select on halodb.vw_mir_device_info_distrib to halo with grant option;

grant select on halodb.vw_mir_device_info_distrib to interface_datamart with grant option;

grant update on halodb.vw_mir_device_info_distrib to halo;

