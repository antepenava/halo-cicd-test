-- liquibase formatted sql
-- changeset HALO:1764328976700 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_safety_topic.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_safety_topic.sql:null:2e401859584af06557242c590d4b23b9cd5e14b5:create

create or replace editionable synonym halo.gom_safety_topic for halodb.vw_gom_safety_topic;

