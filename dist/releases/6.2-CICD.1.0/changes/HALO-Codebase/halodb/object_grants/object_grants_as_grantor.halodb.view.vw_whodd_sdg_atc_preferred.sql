-- liquibase formatted sql
-- changeset HALODB:1764246603690 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_sdg_atc_preferred.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_sdg_atc_preferred.sql:null:575aa456c99d4384efa6c6b2842cf5ac5fd84a8c:create

grant delete on halodb.vw_whodd_sdg_atc_preferred to halo;

grant insert on halodb.vw_whodd_sdg_atc_preferred to halo;

grant select on halodb.vw_whodd_sdg_atc_preferred to halo with grant option;

grant select on halodb.vw_whodd_sdg_atc_preferred to interface_datamart with grant option;

grant update on halodb.vw_whodd_sdg_atc_preferred to halo;

