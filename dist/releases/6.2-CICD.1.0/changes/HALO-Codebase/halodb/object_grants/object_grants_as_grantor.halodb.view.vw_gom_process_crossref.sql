-- liquibase formatted sql
-- changeset HALODB:1764246582002 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_crossref.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_crossref.sql:null:1580e89ae9e889d3fe99b58afe3f1c2760177a7d:create

grant delete on halodb.vw_gom_process_crossref to halo;

grant insert on halodb.vw_gom_process_crossref to halo;

grant select on halodb.vw_gom_process_crossref to halo with grant option;

grant select on halodb.vw_gom_process_crossref to interface_datamart with grant option;

grant update on halodb.vw_gom_process_crossref to halo;

