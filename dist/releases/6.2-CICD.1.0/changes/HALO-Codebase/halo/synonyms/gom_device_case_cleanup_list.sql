-- liquibase formatted sql
-- changeset HALO:1764328965300 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_device_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_device_case_cleanup_list.sql:null:78865f25e06618f90dab581b6121c70f44e3aaea:create

create or replace editionable synonym halo.gom_device_case_cleanup_list for halodb.vw_gom_device_case_cleanup_list;

