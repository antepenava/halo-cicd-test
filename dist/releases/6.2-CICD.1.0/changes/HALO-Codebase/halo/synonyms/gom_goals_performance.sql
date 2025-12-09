-- liquibase formatted sql
-- changeset HALO:1764328970925 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_goals_performance.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_goals_performance.sql:null:0f9abe01c0c2baf7878920d583daddaa7274ac22:create

create or replace editionable synonym halo.gom_goals_performance for halodb.vw_gom_goals_performance;

