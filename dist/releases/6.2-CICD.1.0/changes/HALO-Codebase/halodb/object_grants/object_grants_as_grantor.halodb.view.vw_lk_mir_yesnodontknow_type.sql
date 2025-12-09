-- liquibase formatted sql
-- changeset HALODB:1764246588669 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_yesnodontknow_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_yesnodontknow_type.sql:null:08516fe2eab8a1b8b774c5ed8015a6e9003fa4d3:create

grant select on halodb.vw_lk_mir_yesnodontknow_type to halo;

grant select on halodb.vw_lk_mir_yesnodontknow_type to interface_datamart with grant option;

