-- liquibase formatted sql
-- changeset HALODB:1764246587181 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_imdrf_full.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_imdrf_full.sql:null:fcc22707d3c8ec0aca4fc2a14a6152f19f5e98ac:create

grant delete on halodb.vw_imdrf_full to halo;

grant insert on halodb.vw_imdrf_full to halo;

grant select on halodb.vw_imdrf_full to halo;

grant select on halodb.vw_imdrf_full to interface_datamart with grant option;

grant update on halodb.vw_imdrf_full to halo;

