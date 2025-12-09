-- liquibase formatted sql
-- changeset HALODB:1764246587335 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_imdrf_map_meddra_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_imdrf_map_meddra_load.sql:null:f07b3ef0121e1dfdaf1644e00a4166165046f1e3:create

grant select on halodb.vw_imdrf_map_meddra_load to halo;

grant select on halodb.vw_imdrf_map_meddra_load to interface_datamart with grant option;

