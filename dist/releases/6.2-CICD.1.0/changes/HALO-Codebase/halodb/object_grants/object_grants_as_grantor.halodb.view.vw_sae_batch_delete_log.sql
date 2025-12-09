-- liquibase formatted sql
-- changeset HALODB:1764246599830 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_sae_batch_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_sae_batch_delete_log.sql:null:194f65df36a87d082b2bb921806c0b28ba9a831e:create

grant delete on halodb.vw_sae_batch_delete_log to halo;

grant insert on halodb.vw_sae_batch_delete_log to halo;

grant select on halodb.vw_sae_batch_delete_log to halo with grant option;

grant select on halodb.vw_sae_batch_delete_log to interface_datamart with grant option;

grant update on halodb.vw_sae_batch_delete_log to halo;

