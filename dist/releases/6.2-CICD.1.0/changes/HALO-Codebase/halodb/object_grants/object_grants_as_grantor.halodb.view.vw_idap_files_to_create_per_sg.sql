-- liquibase formatted sql
-- changeset HALODB:1764246586705 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_idap_files_to_create_per_sg.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_idap_files_to_create_per_sg.sql:null:76a6508e06771f307cbf0322f1df3b810525abac:create

grant delete on halodb.vw_idap_files_to_create_per_sg to halo;

grant insert on halodb.vw_idap_files_to_create_per_sg to halo;

grant select on halodb.vw_idap_files_to_create_per_sg to halo with grant option;

grant select on halodb.vw_idap_files_to_create_per_sg to interface_datamart with grant option;

grant update on halodb.vw_idap_files_to_create_per_sg to halo;

