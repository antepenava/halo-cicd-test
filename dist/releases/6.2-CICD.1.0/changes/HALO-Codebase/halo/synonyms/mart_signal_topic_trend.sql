-- liquibase formatted sql
-- changeset HALO:1764328984133 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_signal_topic_trend.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_signal_topic_trend.sql:null:d6aa4be7ecf17e8be531780f9f64242518a808b1:create

create or replace editionable synonym halo.mart_signal_topic_trend for halodb.vw_mart_signal_topic_trend;

