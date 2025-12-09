-- liquibase formatted sql
-- changeset HALODB:1764246591442 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_seq_hlgt_hlt_comp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_seq_hlgt_hlt_comp.sql:null:7c043f18248022e1ec6eaf83729fe16639f36e25:create

grant delete on halodb.vw_meddra_seq_hlgt_hlt_comp to halo;

grant insert on halodb.vw_meddra_seq_hlgt_hlt_comp to halo;

grant select on halodb.vw_meddra_seq_hlgt_hlt_comp to halo with grant option;

grant select on halodb.vw_meddra_seq_hlgt_hlt_comp to interface_datamart with grant option;

grant update on halodb.vw_meddra_seq_hlgt_hlt_comp to halo;

