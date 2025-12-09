-- liquibase formatted sql
-- changeset HALODB:1764246595733 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_similar_incidents.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_similar_incidents.sql:null:15eae57d768b1a8f9ad33ffa41b6922a249ee1d8:create

grant delete on halodb.vw_mir_similar_incidents to halo;

grant insert on halodb.vw_mir_similar_incidents to halo;

grant select on halodb.vw_mir_similar_incidents to halo with grant option;

grant select on halodb.vw_mir_similar_incidents to interface_datamart with grant option;

grant update on halodb.vw_mir_similar_incidents to halo;

