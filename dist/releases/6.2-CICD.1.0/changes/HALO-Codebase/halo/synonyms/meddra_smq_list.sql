-- liquibase formatted sql
-- changeset HALO:1764328986834 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_smq_list.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_smq_list.sql:null:695d4060593fb6f9fb27359579d84cc31bc73bcc:create

create or replace editionable synonym halo.meddra_smq_list for halodb.vw_meddra_smq_list;

