-- liquibase formatted sql
-- changeset HALO:1764328986534 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_smq_config.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_smq_config.sql:null:befedc6af4e9739b42da8bcc21619ed4abf8f533:create

create or replace editionable synonym halo.meddra_smq_config for halodb.vw_meddra_smq_config;

