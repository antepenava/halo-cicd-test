-- liquibase formatted sql
-- changeset HALO:1764328982656 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\imdrf_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/imdrf_load.sql:null:1603c4f8e721772b8c08344f53ad974f1a760490:create

create or replace editionable synonym halo.imdrf_load for halodb.vw_imdrf_load;

