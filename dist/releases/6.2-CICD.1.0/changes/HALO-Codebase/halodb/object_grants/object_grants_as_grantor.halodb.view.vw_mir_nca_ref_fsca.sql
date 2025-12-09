-- liquibase formatted sql
-- changeset HALODB:1764246594826 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_nca_ref_fsca.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_nca_ref_fsca.sql:null:91da700d69cf7bad97cd91c9c41d7e7892861cbe:create

grant delete on halodb.vw_mir_nca_ref_fsca to halo;

grant insert on halodb.vw_mir_nca_ref_fsca to halo;

grant select on halodb.vw_mir_nca_ref_fsca to halo with grant option;

grant select on halodb.vw_mir_nca_ref_fsca to interface_datamart with grant option;

grant update on halodb.vw_mir_nca_ref_fsca to halo;

