-- liquibase formatted sql
-- changeset HALO:1764328992330 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_psr_participating_country.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_psr_participating_country.sql:null:dccf9afd277df85d1e23e9fde3697c07eb2c7dd5:create

create or replace editionable synonym halo.mir_psr_participating_country for halodb.vw_mir_psr_participating_country;

