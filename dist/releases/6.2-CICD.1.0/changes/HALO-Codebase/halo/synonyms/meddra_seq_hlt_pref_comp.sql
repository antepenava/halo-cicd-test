-- liquibase formatted sql
-- changeset HALO:1764328985993 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_seq_hlt_pref_comp.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_seq_hlt_pref_comp.sql:null:870f83dedfdd84212825f5bbab7e6a56fb26f249:create

create or replace editionable synonym halo.meddra_seq_hlt_pref_comp for halodb.vw_meddra_seq_hlt_pref_comp;

