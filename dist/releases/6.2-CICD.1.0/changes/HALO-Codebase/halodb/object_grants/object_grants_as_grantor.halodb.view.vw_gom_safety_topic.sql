-- liquibase formatted sql
-- changeset HALODB:1764246583420 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_safety_topic.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_safety_topic.sql:null:93144e027264d5621ab8e235595fcf4706b7c45b:create

grant delete on halodb.vw_gom_safety_topic to halo;

grant insert on halodb.vw_gom_safety_topic to halo;

grant select on halodb.vw_gom_safety_topic to halo with grant option;

grant select on halodb.vw_gom_safety_topic to interface_datamart with grant option;

grant update on halodb.vw_gom_safety_topic to halo;

