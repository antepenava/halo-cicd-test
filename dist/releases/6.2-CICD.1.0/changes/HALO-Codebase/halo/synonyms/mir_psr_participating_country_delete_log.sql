-- liquibase formatted sql
-- changeset HALO:1764328992400 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_psr_participating_country_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_psr_participating_country_delete_log.sql:null:dcaf56e36b9f153c6870436a25f8b9d56501538d:create

create or replace editionable synonym halo.mir_psr_participating_country_delete_log for halodb.vw_mir_psr_participating_country_delete_log
;

