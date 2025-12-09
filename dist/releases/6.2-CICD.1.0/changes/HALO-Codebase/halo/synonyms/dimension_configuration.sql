-- liquibase formatted sql
-- changeset HALO:1764328959981 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\dimension_configuration.sql
-- sqlcl_snapshot src/database/halo/synonyms/dimension_configuration.sql:null:a4a309a27460f49fe5ba9445d8e1f35a80a82142:create

create or replace editionable synonym halo.dimension_configuration for halodb.vw_dimension_configuration;

