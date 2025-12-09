-- liquibase formatted sql
-- changeset HALODB:1764329638060 stripComments:false  logicalFilePath:HALO-Codebase\halodb\synonyms\halo_ctx.sql
-- sqlcl_snapshot src/database/halodb/synonyms/halo_ctx.sql:null:c180f35c72db6718b00f6b3ad354f85befc6506e:create

create or replace editionable synonym halodb.halo_ctx for halo.halo_ctx;

