-- liquibase formatted sql
-- changeset HALO:1764328984555 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_hlgt_hlt_comp.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_hlgt_hlt_comp.sql:null:4e3739129c1d523bce307db62ccab5b15c3fe0be:create

create or replace editionable synonym halo.meddra_hlgt_hlt_comp for halodb.vw_meddra_hlgt_hlt_comp;

