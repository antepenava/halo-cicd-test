-- liquibase formatted sql
-- changeset HALODB:1764246599602 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_psr_batch.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_psr_batch.sql:null:6556daa1fa1bd2f8ed1b09786238440e6919d173:create

grant delete on halodb.vw_psr_batch to halo;

grant insert on halodb.vw_psr_batch to halo;

grant select on halodb.vw_psr_batch to halo with grant option;

grant select on halodb.vw_psr_batch to interface_datamart with grant option;

grant update on halodb.vw_psr_batch to halo;

