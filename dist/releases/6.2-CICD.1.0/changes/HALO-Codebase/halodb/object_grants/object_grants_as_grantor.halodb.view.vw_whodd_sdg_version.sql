-- liquibase formatted sql
-- changeset HALODB:1764246603978 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_sdg_version.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_sdg_version.sql:null:299828c10ddaa2699a4234c6d30ea95bd211a91a:create

grant delete on halodb.vw_whodd_sdg_version to halo;

grant insert on halodb.vw_whodd_sdg_version to halo;

grant select on halodb.vw_whodd_sdg_version to halo;

grant select on halodb.vw_whodd_sdg_version to interface_datamart with grant option;

grant update on halodb.vw_whodd_sdg_version to halo;

