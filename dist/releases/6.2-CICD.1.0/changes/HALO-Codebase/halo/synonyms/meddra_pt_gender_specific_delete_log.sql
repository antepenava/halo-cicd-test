-- liquibase formatted sql
-- changeset HALO:1764328985589 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_pt_gender_specific_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_pt_gender_specific_delete_log.sql:null:12fc2562d9981a70e408cc8d6dc25ee5e98ff5d7:create

create or replace editionable synonym halo.meddra_pt_gender_specific_delete_log for halodb.vw_meddra_pt_gender_specific_delete_log;

