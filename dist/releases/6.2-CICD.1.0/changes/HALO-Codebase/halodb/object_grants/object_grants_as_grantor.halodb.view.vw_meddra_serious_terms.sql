-- liquibase formatted sql
-- changeset HALODB:1764246591815 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_serious_terms.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_serious_terms.sql:null:17067235fb602256464e07c399dc34b20c021000:create

grant delete on halodb.vw_meddra_serious_terms to halo;

grant insert on halodb.vw_meddra_serious_terms to halo;

grant select on halodb.vw_meddra_serious_terms to halo with grant option;

grant select on halodb.vw_meddra_serious_terms to interface_datamart with grant option;

grant update on halodb.vw_meddra_serious_terms to halo;

