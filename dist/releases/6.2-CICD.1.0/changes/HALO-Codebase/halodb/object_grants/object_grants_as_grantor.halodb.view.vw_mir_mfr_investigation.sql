-- liquibase formatted sql
-- changeset HALODB:1764246594582 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_mfr_investigation.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_mfr_investigation.sql:null:7a9f2508761d1e9f9fbf8faea97c20a9a9721c92:create

grant delete on halodb.vw_mir_mfr_investigation to halo;

grant insert on halodb.vw_mir_mfr_investigation to halo;

grant select on halodb.vw_mir_mfr_investigation to halo with grant option;

grant select on halodb.vw_mir_mfr_investigation to interface_datamart with grant option;

grant update on halodb.vw_mir_mfr_investigation to halo;

