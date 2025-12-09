-- liquibase formatted sql
-- changeset HALODB:1764246603647 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_sdg.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_sdg.sql:null:e0dcd99da2a8e97232b9615bcc7b20bc6677d6dd:create

grant delete on halodb.vw_whodd_sdg to halo;

grant insert on halodb.vw_whodd_sdg to halo;

grant select on halodb.vw_whodd_sdg to halo with grant option;

grant select on halodb.vw_whodd_sdg to interface_datamart with grant option;

grant update on halodb.vw_whodd_sdg to halo;

