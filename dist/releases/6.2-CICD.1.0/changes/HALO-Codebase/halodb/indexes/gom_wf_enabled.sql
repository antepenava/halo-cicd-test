-- liquibase formatted sql
-- changeset HALODB:1764329099154 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_enabled.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_enabled.sql:null:bf964e9fff93e97ada935cd2872880f96a2b09fc:create

create index halodb.gom_wf_enabled on
    halodb.gom_wf (
        wf_enabled
    );

