-- liquibase formatted sql
-- changeset HALODB:1764246599800 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_sae_batch.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_sae_batch.sql:null:c7cb8df1738e6aad0f45b7b40fd1bed4c994c540:create

grant delete on halodb.vw_sae_batch to halo;

grant insert on halodb.vw_sae_batch to halo;

grant select on halodb.vw_sae_batch to halo with grant option;

grant select on halodb.vw_sae_batch to interface_datamart with grant option;

grant update on halodb.vw_sae_batch to halo;

