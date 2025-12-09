-- liquibase formatted sql
-- changeset HALODB:1764246591583 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_seq_intl_ord.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_seq_intl_ord.sql:null:c1b7b19c20abe7564efabbcf3688da4b47eb265e:create

grant delete on halodb.vw_meddra_seq_intl_ord to halo;

grant insert on halodb.vw_meddra_seq_intl_ord to halo;

grant select on halodb.vw_meddra_seq_intl_ord to halo with grant option;

grant select on halodb.vw_meddra_seq_intl_ord to interface_datamart with grant option;

grant update on halodb.vw_meddra_seq_intl_ord to halo;

