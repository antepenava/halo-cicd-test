-- liquibase formatted sql
-- changeset HALO:1764328982753 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\imdrf_map_meddra.sql
-- sqlcl_snapshot src/database/halo/synonyms/imdrf_map_meddra.sql:null:c57be414c22a549f166358408cfcfebf9ca76994:create

create or replace editionable synonym halo.imdrf_map_meddra for halodb.vw_imdrf_map_meddra;

