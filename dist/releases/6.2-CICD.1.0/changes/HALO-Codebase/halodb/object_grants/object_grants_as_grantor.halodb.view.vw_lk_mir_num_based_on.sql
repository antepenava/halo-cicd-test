-- liquibase formatted sql
-- changeset HALODB:1764246588341 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_num_based_on.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_num_based_on.sql:null:949e9f32b1df49f4e34f38d868acfe6ddbeb84b6:create

grant delete on halodb.vw_lk_mir_num_based_on to halo;

grant insert on halodb.vw_lk_mir_num_based_on to halo;

grant select on halodb.vw_lk_mir_num_based_on to halo with grant option;

grant select on halodb.vw_lk_mir_num_based_on to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_num_based_on to halo;

