-- liquibase formatted sql
-- changeset HALODB:1764246591165 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_pref_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_pref_term.sql:null:53837581b1309fe4ed322eb8c8b31292b58fe317:create

grant delete on halodb.vw_meddra_pref_term to halo;

grant insert on halodb.vw_meddra_pref_term to halo;

grant select on halodb.vw_meddra_pref_term to halo with grant option;

grant select on halodb.vw_meddra_pref_term to interface_datamart with grant option;

grant update on halodb.vw_meddra_pref_term to halo;

