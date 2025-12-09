-- liquibase formatted sql
-- changeset HALO:1764328984810 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_hlt_pref_comp.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_hlt_pref_comp.sql:null:4e689bcd52613ba81ae45512133bcd77573d69d3:create

create or replace editionable synonym halo.meddra_hlt_pref_comp for halodb.vw_meddra_hlt_pref_comp;

