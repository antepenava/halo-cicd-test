-- liquibase formatted sql
-- changeset HALO:1764328964449 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_data_loader_staging_final.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_data_loader_staging_final.sql:null:c0120b249a5190b8e93f10f064432d6c5794e359:create

create or replace editionable synonym halo.gom_data_loader_staging_final for halodb.vw_gom_data_loader_staging_final;

