-- liquibase formatted sql
-- changeset HALO:1764328961421 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_term_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_term_load.sql:null:f48423c13735902c9106f2070ad6d1a6dc82ef30:create

create or replace editionable synonym halo.gmdn_term_load for halodb.vw_gmdn_term_load;

