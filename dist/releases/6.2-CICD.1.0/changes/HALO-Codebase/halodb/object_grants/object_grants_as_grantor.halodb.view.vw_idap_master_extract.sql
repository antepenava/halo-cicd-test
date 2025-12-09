-- liquibase formatted sql
-- changeset HALODB:1764246586785 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_idap_master_extract.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_idap_master_extract.sql:null:f0b6ebe36cb3fb64759e50d94e05d44a67fbc78f:create

grant delete on halodb.vw_idap_master_extract to halo;

grant insert on halodb.vw_idap_master_extract to halo;

grant select on halodb.vw_idap_master_extract to halo with grant option;

grant select on halodb.vw_idap_master_extract to interface_datamart with grant option;

grant update on halodb.vw_idap_master_extract to halo;

