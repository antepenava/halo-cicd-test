-- liquibase formatted sql
-- changeset HALODB:1764246595165 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_pmcfpmpf_id.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_pmcfpmpf_id.sql:null:f938515905941bc5e0112babb8ef224ce7295b25:create

grant delete on halodb.vw_mir_pmcfpmpf_id to halo;

grant insert on halodb.vw_mir_pmcfpmpf_id to halo;

grant select on halodb.vw_mir_pmcfpmpf_id to halo with grant option;

grant select on halodb.vw_mir_pmcfpmpf_id to interface_datamart with grant option;

grant update on halodb.vw_mir_pmcfpmpf_id to halo;

