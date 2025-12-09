-- liquibase formatted sql
-- changeset HALODB:1764329096091 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_attachment_otidx.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_attachment_otidx.sql:null:2fd2c1436584a1cdfbd79c17922a8398e06001a7:create

create index halodb.gom_attachment_otidx on
    halodb.gom_attachment (
        related_narrative
    )
        indextype is ctxsys.context;

