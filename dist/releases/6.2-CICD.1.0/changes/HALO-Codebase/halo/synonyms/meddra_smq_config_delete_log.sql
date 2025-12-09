-- liquibase formatted sql
-- changeset HALO:1764328986633 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_smq_config_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_smq_config_delete_log.sql:null:1fa69b9d83c1ec2209eb7b4b98695b3220f0b255:create

create or replace editionable synonym halo.meddra_smq_config_delete_log for halodb.vw_meddra_smq_config_delete_log;

