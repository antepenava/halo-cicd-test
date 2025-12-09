-- liquibase formatted sql
-- changeset HALODB:1764325016062 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_low_level_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_low_level_term.sql:null:9f5edc721eba336cc6cc606182c854b0577a2289:create

grant delete on halodb.vw_meddra_low_level_term to halo;

grant insert on halodb.vw_meddra_low_level_term to halo;

grant select on halodb.vw_meddra_low_level_term to halo with grant option;

grant select on halodb.vw_meddra_low_level_term to interface_datamart with grant option;

-- grant select on halodb.vw_meddra_low_level_term to utplsql3;

grant update on halodb.vw_meddra_low_level_term to halo;

