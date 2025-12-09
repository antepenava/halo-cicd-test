-- liquibase formatted sql
-- changeset HALO:1764328970637 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_form_configuration.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_form_configuration.sql:null:8aea0438afa7ab80b988f14e1a53a14b20a30dac:create

create or replace editionable synonym halo.gom_form_configuration for halodb.vw_gom_form_configuration;

