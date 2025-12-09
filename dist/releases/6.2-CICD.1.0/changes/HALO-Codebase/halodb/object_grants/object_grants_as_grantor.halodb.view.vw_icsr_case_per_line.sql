-- liquibase formatted sql
-- changeset HALODB:1764246586503 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_icsr_case_per_line.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_icsr_case_per_line.sql:null:cbfc21e97fcd73b9c91dd00f483d26255f0b3d15:create

grant delete on halodb.vw_icsr_case_per_line to halo;

grant insert on halodb.vw_icsr_case_per_line to halo;

grant select on halodb.vw_icsr_case_per_line to halo with grant option;

grant select on halodb.vw_icsr_case_per_line to interface_datamart with grant option;

grant update on halodb.vw_icsr_case_per_line to halo;

