-- liquibase formatted sql
-- changeset HALO:1764328986980 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_smq_llt_changes.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_smq_llt_changes.sql:null:5a31856d120116bd1be2b9f37625b0237c3b5f2d:create

create or replace editionable synonym halo.meddra_smq_llt_changes for halodb.vw_meddra_smq_llt_changes;

