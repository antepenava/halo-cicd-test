-- liquibase formatted sql
-- changeset HALO:1764328989630 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_device_info_distrib.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_device_info_distrib.sql:null:61f40851354d82b971e34c6475d1e8106f35d1f5:create

create or replace editionable synonym halo.mir_device_info_distrib for halodb.vw_mir_device_info_distrib;

