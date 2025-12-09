-- liquibase formatted sql
-- changeset HALODB:1764246573219 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_edqm_phf_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_edqm_phf_load.sql:null:f045bb9bf83f9a32136bafe89db161bd71ead733:create

grant delete on halodb.vw_edqm_phf_load to halo;

grant insert on halodb.vw_edqm_phf_load to halo;

grant select on halodb.vw_edqm_phf_load to halo with grant option;

grant select on halodb.vw_edqm_phf_load to interface_datamart with grant option;

grant update on halodb.vw_edqm_phf_load to halo;

