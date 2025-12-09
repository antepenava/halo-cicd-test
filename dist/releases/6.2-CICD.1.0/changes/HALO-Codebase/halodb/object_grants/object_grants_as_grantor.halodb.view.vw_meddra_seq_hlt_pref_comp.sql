-- liquibase formatted sql
-- changeset HALODB:1764246591508 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_seq_hlt_pref_comp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_seq_hlt_pref_comp.sql:null:04cdf082b68468ebb5426423b6e941fa11278480:create

grant delete on halodb.vw_meddra_seq_hlt_pref_comp to halo;

grant insert on halodb.vw_meddra_seq_hlt_pref_comp to halo;

grant select on halodb.vw_meddra_seq_hlt_pref_comp to halo with grant option;

grant select on halodb.vw_meddra_seq_hlt_pref_comp to interface_datamart with grant option;

grant update on halodb.vw_meddra_seq_hlt_pref_comp to halo;

