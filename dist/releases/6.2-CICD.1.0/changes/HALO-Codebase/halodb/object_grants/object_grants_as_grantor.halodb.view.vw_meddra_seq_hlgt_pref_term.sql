-- liquibase formatted sql
-- changeset HALODB:1764246591475 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_seq_hlgt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_seq_hlgt_pref_term.sql:null:044fcc2670ff3c1cd9383099e557832db4bb7f89:create

grant delete on halodb.vw_meddra_seq_hlgt_pref_term to halo;

grant insert on halodb.vw_meddra_seq_hlgt_pref_term to halo;

grant select on halodb.vw_meddra_seq_hlgt_pref_term to halo with grant option;

grant select on halodb.vw_meddra_seq_hlgt_pref_term to interface_datamart with grant option;

grant update on halodb.vw_meddra_seq_hlgt_pref_term to halo;

