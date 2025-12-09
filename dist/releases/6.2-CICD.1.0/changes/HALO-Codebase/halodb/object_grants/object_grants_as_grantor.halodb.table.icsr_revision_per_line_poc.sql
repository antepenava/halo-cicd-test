-- liquibase formatted sql
-- changeset HALODB:1764246570319 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.icsr_revision_per_line_poc.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.icsr_revision_per_line_poc.sql:null:a9144d42c0ffe581346761a946788becbe977634:create

grant select on halodb.icsr_revision_per_line_poc to halo;

