-- liquibase formatted sql
-- changeset HALODB:1764246588305 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_nomenclature_system.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_nomenclature_system.sql:null:38bd13a75a9563ee6e1027e0eb243e66131f24de:create

grant delete on halodb.vw_lk_mir_nomenclature_system to halo;

grant insert on halodb.vw_lk_mir_nomenclature_system to halo;

grant select on halodb.vw_lk_mir_nomenclature_system to halo with grant option;

grant select on halodb.vw_lk_mir_nomenclature_system to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_nomenclature_system to halo;

