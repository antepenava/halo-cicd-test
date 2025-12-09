-- liquibase formatted sql
-- changeset HALO:1764328965595 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_dupl_config.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_dupl_config.sql:null:7c5cd0f9c7461d2fa922e52322d05924f2e5e48a:create

create or replace editionable synonym halo.gom_dupl_config for halodb.vw_gom_dupl_config;

