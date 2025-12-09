-- liquibase formatted sql
-- changeset HALO:1764328959913 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\device_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halo/synonyms/device_case_cleanup_list.sql:null:173716b960afa0ece4837ee122e640bafd458af7:create

create or replace editionable synonym halo.device_case_cleanup_list for halodb.vw_device_case_cleanup_list;

