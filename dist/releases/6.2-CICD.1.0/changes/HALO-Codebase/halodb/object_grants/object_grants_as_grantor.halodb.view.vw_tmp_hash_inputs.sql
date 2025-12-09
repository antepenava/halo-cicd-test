-- liquibase formatted sql
-- changeset HALODB:1764246600719 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_tmp_hash_inputs.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_tmp_hash_inputs.sql:null:6ce24df12e2a76633d0de8099052e1f81d95327f:create

grant delete on halodb.vw_tmp_hash_inputs to halo;

grant insert on halodb.vw_tmp_hash_inputs to halo;

grant select on halodb.vw_tmp_hash_inputs to halo with grant option;

grant select on halodb.vw_tmp_hash_inputs to interface_datamart with grant option;

grant update on halodb.vw_tmp_hash_inputs to halo;

