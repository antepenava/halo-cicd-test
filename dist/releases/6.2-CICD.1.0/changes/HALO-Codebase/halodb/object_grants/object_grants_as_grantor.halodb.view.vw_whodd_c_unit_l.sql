-- liquibase formatted sql
-- changeset HALODB:1764246603023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_unit_l.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_unit_l.sql:null:c29c68db9f26c87ddc4ecf79c36f0df76f5d19cc:create

grant delete on halodb.vw_whodd_c_unit_l to halo;

grant insert on halodb.vw_whodd_c_unit_l to halo;

grant select on halodb.vw_whodd_c_unit_l to halo with grant option;

grant select on halodb.vw_whodd_c_unit_l to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_unit_l to halo;

