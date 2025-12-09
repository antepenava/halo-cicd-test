-- liquibase formatted sql
-- changeset HALO:1764328982606 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\imdrf_full.sql
-- sqlcl_snapshot src/database/halo/synonyms/imdrf_full.sql:null:37eedf2da5f6153562954b27eb39b21d68ba8e64:create

create or replace editionable synonym halo.imdrf_full for halodb.vw_imdrf_full;

