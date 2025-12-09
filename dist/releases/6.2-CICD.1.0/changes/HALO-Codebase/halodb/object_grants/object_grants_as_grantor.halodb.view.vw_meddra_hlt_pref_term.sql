-- liquibase formatted sql
-- changeset HALODB:1764246590917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_hlt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_hlt_pref_term.sql:null:21e8e67570c74555fe89672954f08cc5a9f1a4b7:create

grant delete on halodb.vw_meddra_hlt_pref_term to halo;

grant insert on halodb.vw_meddra_hlt_pref_term to halo;

grant select on halodb.vw_meddra_hlt_pref_term to halo with grant option;

grant select on halodb.vw_meddra_hlt_pref_term to interface_datamart with grant option;

grant update on halodb.vw_meddra_hlt_pref_term to halo;

