-- liquibase formatted sql
-- changeset HALO:1764328987052 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_smq_pt_changes.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_smq_pt_changes.sql:null:36570d1692bc72f294dea3fc1b03834536e6d9cc:create

create or replace editionable synonym halo.meddra_smq_pt_changes for halodb.vw_meddra_smq_pt_changes;

