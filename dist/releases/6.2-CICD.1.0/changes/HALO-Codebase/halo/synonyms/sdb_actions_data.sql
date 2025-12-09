-- liquibase formatted sql
-- changeset HALO:1764329000410 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\sdb_actions_data.sql
-- sqlcl_snapshot src/database/halo/synonyms/sdb_actions_data.sql:null:685a0ba7495ff896eb0cf592140ba5f0fac20e3d:create

create or replace editionable synonym halo.sdb_actions_data for halodb.vw_sdb_actions_data;

