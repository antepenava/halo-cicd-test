-- liquibase formatted sql
-- changeset HALODB:1764246579613 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_fu_intake_staging.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_fu_intake_staging.sql:null:599e452d5f94b389eb4bb213d7c5c891bc484089:create

grant delete on halodb.vw_gom_fu_intake_staging to halo;

grant insert on halodb.vw_gom_fu_intake_staging to halo;

grant select on halodb.vw_gom_fu_intake_staging to halo with grant option;

grant select on halodb.vw_gom_fu_intake_staging to interface_datamart with grant option;

grant update on halodb.vw_gom_fu_intake_staging to halo;

