-- liquibase formatted sql
-- changeset HALO:1764328970710 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_form_master_config.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_form_master_config.sql:null:19b67ac5e503284c553fe2739591a5106cae5668:create

create or replace editionable synonym halo.gom_form_master_config for halodb.vw_gom_form_master_config;

