-- liquibase formatted sql
-- changeset HALO:1764328982701 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\imdrf_map_fda.sql
-- sqlcl_snapshot src/database/halo/synonyms/imdrf_map_fda.sql:null:adcc6a5b7ef9174bf2e02aef00829486ed45a59c:create

create or replace editionable synonym halo.imdrf_map_fda for halodb.vw_imdrf_map_fda;

