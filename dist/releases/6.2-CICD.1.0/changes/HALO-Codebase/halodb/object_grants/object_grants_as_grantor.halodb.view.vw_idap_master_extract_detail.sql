-- liquibase formatted sql
-- changeset HALODB:1764246586827 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_idap_master_extract_detail.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_idap_master_extract_detail.sql:null:87937d056f5828ee1608eb82b6402a7d18c6f6f2:create

grant delete on halodb.vw_idap_master_extract_detail to halo;

grant insert on halodb.vw_idap_master_extract_detail to halo;

grant select on halodb.vw_idap_master_extract_detail to halo with grant option;

grant select on halodb.vw_idap_master_extract_detail to interface_datamart with grant option;

grant update on halodb.vw_idap_master_extract_detail to halo;

