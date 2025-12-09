-- liquibase formatted sql
-- changeset HALODB:1764246587631 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_dev_injury_status.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_dev_injury_status.sql:null:a762078e57d47c2a37264b780b100366f869996b:create

grant select on halodb.vw_lk_dev_injury_status to halo;

grant select on halodb.vw_lk_dev_injury_status to interface_datamart with grant option;

