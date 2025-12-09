-- liquibase formatted sql
-- changeset HALO:1764328970849 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_goals_performance .sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_goals_performance .sql:null:4bd7bdbf91525a275c86cd4bc654fb5656dd795d:create

create or replace editionable synonym halo."GOM_GOALS_PERFORMANCE " for halodb.vw_gom_goals_performance;

