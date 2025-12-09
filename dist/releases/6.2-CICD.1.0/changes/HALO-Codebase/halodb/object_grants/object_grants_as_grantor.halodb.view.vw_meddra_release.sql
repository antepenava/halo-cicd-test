-- liquibase formatted sql
-- changeset HALODB:1764246591330 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_release.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_release.sql:null:c4a677338304e37db91530a72258f3cd13ee183e:create

grant delete on halodb.vw_meddra_release to halo;

grant insert on halodb.vw_meddra_release to halo;

grant select on halodb.vw_meddra_release to halo with grant option;

grant select on halodb.vw_meddra_release to interface_datamart with grant option;

grant update on halodb.vw_meddra_release to halo;

