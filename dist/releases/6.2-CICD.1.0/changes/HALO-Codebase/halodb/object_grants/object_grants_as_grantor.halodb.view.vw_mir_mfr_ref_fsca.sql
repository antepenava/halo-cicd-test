-- liquibase formatted sql
-- changeset HALODB:1764246594667 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_mfr_ref_fsca.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_mfr_ref_fsca.sql:null:c9cb03b7a54e4eecd67c9c3f7535556fa808f61d:create

grant delete on halodb.vw_mir_mfr_ref_fsca to halo;

grant insert on halodb.vw_mir_mfr_ref_fsca to halo;

grant select on halodb.vw_mir_mfr_ref_fsca to halo with grant option;

grant select on halodb.vw_mir_mfr_ref_fsca to interface_datamart with grant option;

grant update on halodb.vw_mir_mfr_ref_fsca to halo;

