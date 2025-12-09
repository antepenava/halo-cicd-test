-- liquibase formatted sql
-- changeset HALO:1764328964139 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_data_load_history.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_data_load_history.sql:null:bf2d3f8856b2b92d633dce77746182617fd9f38f:create

create or replace editionable synonym halo.gom_data_load_history for halodb.vw_gom_data_load_history;

