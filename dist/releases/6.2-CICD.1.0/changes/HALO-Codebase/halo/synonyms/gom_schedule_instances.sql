-- liquibase formatted sql
-- changeset HALO:1764328976915 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_schedule_instances.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_schedule_instances.sql:null:7d62ee7a4dd697fb4f622881848a0bc1b88b1aec:create

create or replace editionable synonym halo.gom_schedule_instances for halodb.vw_gom_schedule_instances;

