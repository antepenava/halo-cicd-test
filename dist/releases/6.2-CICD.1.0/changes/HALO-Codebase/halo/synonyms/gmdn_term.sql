-- liquibase formatted sql
-- changeset HALO:1764328961269 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_term.sql:null:7af07a400cb36d21fe7f6bfa1d6fcea329c4c4c0:create

create or replace editionable synonym halo.gmdn_term for halodb.vw_gmdn_term;

