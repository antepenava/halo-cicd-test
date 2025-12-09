-- liquibase formatted sql
-- changeset HALODB:1764246573737 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdnct_x_collection.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdnct_x_collection.sql:null:26b776e898a0fa983074ff985f000719730737eb:create

grant delete on halodb.vw_gmdnct_x_collection to halo;

grant insert on halodb.vw_gmdnct_x_collection to halo;

grant select on halodb.vw_gmdnct_x_collection to halo with grant option;

grant select on halodb.vw_gmdnct_x_collection to interface_datamart with grant option;

grant update on halodb.vw_gmdnct_x_collection to halo;

