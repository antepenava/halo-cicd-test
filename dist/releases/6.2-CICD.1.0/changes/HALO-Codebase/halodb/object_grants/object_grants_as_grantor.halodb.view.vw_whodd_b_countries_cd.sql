-- liquibase formatted sql
-- changeset HALODB:1764246601187 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_countries_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_countries_cd.sql:null:9ac7dc92c0fbbc18de435871108ae852cae235fd:create

grant delete on halodb.vw_whodd_b_countries_cd to halo;

grant insert on halodb.vw_whodd_b_countries_cd to halo;

grant select on halodb.vw_whodd_b_countries_cd to halo;

grant select on halodb.vw_whodd_b_countries_cd to interface_datamart;

grant update on halodb.vw_whodd_b_countries_cd to halo;

