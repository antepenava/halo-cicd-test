-- liquibase formatted sql
-- changeset HALODB:1764246586743 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_idap_files_to_include_always.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_idap_files_to_include_always.sql:null:d22ff61551e6434887cf2fd54e3c4f0635a1f6e3:create

grant delete on halodb.vw_idap_files_to_include_always to halo;

grant insert on halodb.vw_idap_files_to_include_always to halo;

grant select on halodb.vw_idap_files_to_include_always to halo with grant option;

grant select on halodb.vw_idap_files_to_include_always to interface_datamart with grant option;

grant update on halodb.vw_idap_files_to_include_always to halo;

