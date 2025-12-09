-- liquibase formatted sql
-- changeset HALODB:1764246591711 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_seq_soc_hlgt_comp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_seq_soc_hlgt_comp.sql:null:e0ee0e48361f02b5050fc192eb16ffa0d075f684:create

grant delete on halodb.vw_meddra_seq_soc_hlgt_comp to halo;

grant insert on halodb.vw_meddra_seq_soc_hlgt_comp to halo;

grant select on halodb.vw_meddra_seq_soc_hlgt_comp to halo with grant option;

grant select on halodb.vw_meddra_seq_soc_hlgt_comp to interface_datamart with grant option;

grant update on halodb.vw_meddra_seq_soc_hlgt_comp to halo;

