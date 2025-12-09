-- liquibase formatted sql
-- changeset HALODB:1764325014786 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_map_reported_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_map_reported_term.sql:null:d5a5ad396ec08cab88cdb01de1424fa1e8768208:create

grant delete on halodb.vw_map_reported_term to halo;

grant insert on halodb.vw_map_reported_term to halo;

grant select on halodb.vw_map_reported_term to halo with grant option;

grant select on halodb.vw_map_reported_term to interface_datamart with grant option;

-- grant select on halodb.vw_map_reported_term to utplsql3;

grant update on halodb.vw_map_reported_term to halo;

