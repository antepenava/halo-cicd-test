-- liquibase formatted sql
-- changeset HALODB:1764246591771 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_seq_soc_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_seq_soc_term.sql:null:92b9c307e1a394eea0251e5d89622ab2a142eeed:create

grant delete on halodb.vw_meddra_seq_soc_term to halo;

grant insert on halodb.vw_meddra_seq_soc_term to halo;

grant select on halodb.vw_meddra_seq_soc_term to halo with grant option;

grant select on halodb.vw_meddra_seq_soc_term to interface_datamart with grant option;

grant update on halodb.vw_meddra_seq_soc_term to halo;

