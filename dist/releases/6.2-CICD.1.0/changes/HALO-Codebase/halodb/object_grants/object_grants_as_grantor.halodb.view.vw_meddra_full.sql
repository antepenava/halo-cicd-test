-- liquibase formatted sql
-- changeset HALODB:1764246590359 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_full.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_full.sql:null:83934cfb40b0d245e8ea7508c5b0d681aeed925b:create

grant delete on halodb.vw_meddra_full to halo;

grant insert on halodb.vw_meddra_full to halo;

grant select on halodb.vw_meddra_full to halo with grant option;

grant select on halodb.vw_meddra_full to interface_datamart with grant option;

grant update on halodb.vw_meddra_full to halo;

