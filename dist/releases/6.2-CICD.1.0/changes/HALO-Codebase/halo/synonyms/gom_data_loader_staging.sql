-- liquibase formatted sql
-- changeset HALO:1764328964365 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_data_loader_staging.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_data_loader_staging.sql:null:23a6ccd20c2d4b24f1453eb3875e5915990413d7:create

create or replace editionable synonym halo.gom_data_loader_staging for halodb.vw_gom_data_loader_staging;

