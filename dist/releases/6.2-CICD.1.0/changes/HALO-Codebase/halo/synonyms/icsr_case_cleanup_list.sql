-- liquibase formatted sql
-- changeset HALO:1764328981418 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\icsr_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halo/synonyms/icsr_case_cleanup_list.sql:null:c8768d9afc4e0fa3624d4096711a6b71e6970c36:create

create or replace editionable synonym halo.icsr_case_cleanup_list for halodb.vw_icsr_case_cleanup_list;

