-- liquibase formatted sql
-- changeset HALODB:1764246603805 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_sdg_content.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_sdg_content.sql:null:2c12f0ccc8ac51a3e1b10c1d98e3236bcfe8b6f4:create

grant delete on halodb.vw_whodd_sdg_content to halo;

grant insert on halodb.vw_whodd_sdg_content to halo;

grant select on halodb.vw_whodd_sdg_content to halo with grant option;

grant select on halodb.vw_whodd_sdg_content to interface_datamart with grant option;

grant update on halodb.vw_whodd_sdg_content to halo;

