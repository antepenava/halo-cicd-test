-- liquibase formatted sql
-- changeset HALODB:1764325017715 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_x_collection.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_x_collection.sql:null:1da6fe84f1c76ec3955551d55ffdae597f78f2c4:create

grant delete on halodb.vw_meddra_x_collection to halo;

grant insert on halodb.vw_meddra_x_collection to halo;

grant select on halodb.vw_meddra_x_collection to halo with grant option;

grant select on halodb.vw_meddra_x_collection to interface_datamart with grant option;

-- grant select on halodb.vw_meddra_x_collection to utplsql3;

grant update on halodb.vw_meddra_x_collection to halo;

