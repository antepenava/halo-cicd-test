-- liquibase formatted sql
-- changeset HALO:1764328983235 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\map_reported_device.sql
-- sqlcl_snapshot src/database/halo/synonyms/map_reported_device.sql:null:30bffc57cfe65b1b547c004155b3eb36ec643a0a:create

create or replace editionable synonym halo.map_reported_device for halodb.vw_map_reported_device;

