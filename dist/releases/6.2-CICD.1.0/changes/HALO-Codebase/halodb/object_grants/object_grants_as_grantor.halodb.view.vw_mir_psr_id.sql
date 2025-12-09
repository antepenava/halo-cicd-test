-- liquibase formatted sql
-- changeset HALODB:1764246595354 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_psr_id.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_psr_id.sql:null:fe5218700c0aaae7230115fedf2e3ff153089276:create

grant delete on halodb.vw_mir_psr_id to halo;

grant insert on halodb.vw_mir_psr_id to halo;

grant select on halodb.vw_mir_psr_id to halo with grant option;

grant select on halodb.vw_mir_psr_id to interface_datamart with grant option;

grant update on halodb.vw_mir_psr_id to halo;

