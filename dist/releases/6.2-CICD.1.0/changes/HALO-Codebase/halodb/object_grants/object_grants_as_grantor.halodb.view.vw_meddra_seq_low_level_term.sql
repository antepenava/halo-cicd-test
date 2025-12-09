-- liquibase formatted sql
-- changeset HALODB:1764246591619 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_seq_low_level_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_seq_low_level_term.sql:null:2e4cf0041b442441765c9cb44110fbb82e3f0f31:create

grant delete on halodb.vw_meddra_seq_low_level_term to halo;

grant insert on halodb.vw_meddra_seq_low_level_term to halo;

grant select on halodb.vw_meddra_seq_low_level_term to halo with grant option;

grant select on halodb.vw_meddra_seq_low_level_term to interface_datamart with grant option;

grant update on halodb.vw_meddra_seq_low_level_term to halo;

