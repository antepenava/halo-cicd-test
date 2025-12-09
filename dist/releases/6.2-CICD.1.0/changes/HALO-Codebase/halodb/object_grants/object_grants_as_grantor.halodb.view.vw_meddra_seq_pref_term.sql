-- liquibase formatted sql
-- changeset HALODB:1764246591660 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_seq_pref_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_seq_pref_term.sql:null:8f3cc3f45ffab279da8e06163de96c4db19707ee:create

grant delete on halodb.vw_meddra_seq_pref_term to halo;

grant insert on halodb.vw_meddra_seq_pref_term to halo;

grant select on halodb.vw_meddra_seq_pref_term to halo with grant option;

grant select on halodb.vw_meddra_seq_pref_term to interface_datamart with grant option;

grant update on halodb.vw_meddra_seq_pref_term to halo;

