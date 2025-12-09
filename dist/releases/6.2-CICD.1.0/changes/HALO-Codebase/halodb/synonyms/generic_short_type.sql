-- liquibase formatted sql
-- changeset HALODB:1764329637993 stripComments:false  logicalFilePath:HALO-Codebase\halodb\synonyms\generic_short_type.sql
-- sqlcl_snapshot src/database/halodb/synonyms/generic_short_type.sql:null:932f6eefaaf3bf91b8ff6b146463c252e0a8a343:create

create or replace editionable synonym halodb.generic_short_type for halo.generic_short_type;

