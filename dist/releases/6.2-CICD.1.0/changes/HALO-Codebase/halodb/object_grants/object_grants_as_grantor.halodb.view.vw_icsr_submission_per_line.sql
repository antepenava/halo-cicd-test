-- liquibase formatted sql
-- changeset HALODB:1764246586669 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_icsr_submission_per_line.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_icsr_submission_per_line.sql:null:7d52c00e2455da55daf7999f732e4c46ba2a9b6b:create

grant delete on halodb.vw_icsr_submission_per_line to halo;

grant insert on halodb.vw_icsr_submission_per_line to halo;

grant select on halodb.vw_icsr_submission_per_line to halo with grant option;

grant select on halodb.vw_icsr_submission_per_line to interface_datamart with grant option;

grant update on halodb.vw_icsr_submission_per_line to halo;

