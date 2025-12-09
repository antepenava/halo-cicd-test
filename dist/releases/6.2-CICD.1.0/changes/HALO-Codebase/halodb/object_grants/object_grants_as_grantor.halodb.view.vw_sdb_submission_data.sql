-- liquibase formatted sql
-- changeset HALODB:1764246599949 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_sdb_submission_data.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_sdb_submission_data.sql:null:bc2083dffef6ce65b7ff89357f8b0f5a20dc45ed:create

grant delete on halodb.vw_sdb_submission_data to halo;

grant insert on halodb.vw_sdb_submission_data to halo;

grant select on halodb.vw_sdb_submission_data to halo with grant option;

grant select on halodb.vw_sdb_submission_data to interface_datamart with grant option;

grant update on halodb.vw_sdb_submission_data to halo;

